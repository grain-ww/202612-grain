#!/usr/bin/env bash
# rebuild-outer.sh -- switch this pier to THIS checkout's NixOS config.
#
# RUN FROM A HOST tmux (0:rishi), OUTSIDE ai-jail (3.7.1).
# ai-jail sets "no new privileges", so sudo / nixos-rebuild escalates only from
# the outer host shell, while gemini-4-neon runs via agy inside 1:incense.
#
# Anchored to the directory that contains this script (same law as fleet-loop):
# a Host pier may have grain-incense / grain-pheromone / grain-petrichor and no
# ~/grain. Dallas as Petrichor: pull in grain-petrichor, then
#   bash nixos/rebuild-outer.sh
# from that tree's root. The flake path is this script's directory, never a
# hardcoded /home/keeper/grain.
#
# The flake target follows the hostname: a host whose name equals local.kyri's
# GRAIN_HOST_NAME row switches pier (the Google Cloud pier), and the elder
# Dallas VPS, still named pier on its own disk, switches dallas-keeper (staged
# for deletion). GRAIN_NIXOS_HOST names a target by hand.
#
# The switch reads an INFUSED copy: configuration.nix is a template whose SSH
# keys are placeholders, and infuse.sh fills them from local.kyri. A switch
# from the bare template would seat placeholder keys, and a pier whose only
# keys come from this config (a fresh install, with no ~/.ssh/authorized_keys)
# would close its own SSH door. So the script stages the flake in a temporary
# folder, infuses it, refuses while any placeholder remains, and switches that.
#
# If /etc/nixos is absent or a broken symlink (the old ~/grain path), skip the
# copy and switch the staged flake anyway.
#
set -euo pipefail

REPO=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ETC=/etc/nixos
STAMP="$(TZ=America/New_York date +%Y%m%d-%H%M%S)"
NAME=$(hostname)
GCP_NAME=$(awk '$1 == "GRAIN_HOST_NAME" { print $2 }' "$REPO/local.kyri" 2>/dev/null || true)
if [ -n "${GRAIN_NIXOS_HOST:-}" ]; then HOST=$GRAIN_NIXOS_HOST
elif [ -n "$GCP_NAME" ] && [ "$NAME" = "$GCP_NAME" ]; then HOST=pier
elif [ "$NAME" = pier ]; then HOST=dallas-keeper
else HOST=$NAME
fi

case "$HOST" in
  pier|dallas-keeper) ;;
  *) echo "rebuild-outer: no flake target for host '$NAME'" >&2
     echo "  (set GRAIN_NIXOS_HOST=pier or dallas-keeper)" >&2
     exit 2 ;;
esac

STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
cp "$REPO"/flake.lock "$STAGE"/
for f in "$REPO"/*.nix; do
  GRAIN_NIXOS_TEMPLATE="$f" sh "$REPO/infuse.sh" > "$STAGE/$(basename "$f")"
done
if [ -d "$REPO/parts" ]; then
  mkdir -p "$STAGE/parts"
  for f in "$REPO"/parts/*.nix; do
    [ -f "$f" ] || continue
    GRAIN_NIXOS_TEMPLATE="$f" sh "$REPO/infuse.sh" > "$STAGE/parts/$(basename "$f")"
  done
fi
if grep -rqE 'GRAIN_(HOST|STEWARD|VERTEX)_' "$STAGE" --include='*.nix'; then
  echo "rebuild-outer: placeholders remain after infusion;" >&2
  echo "  write this pier's values into $REPO/local.kyri first" >&2
  exit 2
fi

# A pier whose sudo asks for a password, with that password unset, closes its
# own sudo door. Refuse the switch until the steward's password is set.
STEWARD=$(id -un)
NEEDS=$(nix eval --raw \
  "path:$STAGE#nixosConfigurations.\"$HOST\".config.security.sudo.wheelNeedsPassword" \
  --apply 'b: if b then "yes" else "no"')
# (When sudo already asks for a password, that password is set; the check
# reads the password state only while sudo opens without one.)
if [ "$NEEDS" = yes ] && sudo -n true 2>/dev/null; then
  PW=$(sudo -n passwd -S "$STEWARD" 2>/dev/null | awk '{print $2}')
  if [ "$PW" != P ]; then
    echo "rebuild-outer: sudo will ask for $STEWARD's password, and it is unset" >&2
    echo "  run: sudo passwd $STEWARD   (then run this script again)" >&2
    exit 2
  fi
fi

echo "== rebuild-outer $STAMP =="
echo "flake    -> $REPO#$HOST (infused copy in $STAGE)"

# 1. Sync only when /etc/nixos is a SEPARATE live file from this checkout.
if [ ! -e "$ETC/configuration.nix" ]; then
  echo "sync     -> skipped; $ETC/configuration.nix absent (empty dir or broken symlink)"
elif [ "$REPO/configuration.nix" -ef "$ETC/configuration.nix" ]; then
  echo "sync     -> skipped; /etc/nixos already tracks this checkout (symlinked)"
else
  sudo cp -a "$ETC/configuration.nix" "$ETC/configuration.nix.bak-$STAMP"
  echo "backed up -> $ETC/configuration.nix.bak-$STAMP"
  sudo cp "$STAGE/configuration.nix" "$ETC/configuration.nix"
  echo "synced   -> $ETC/configuration.nix (infused)"
fi

# 2. Switch. ai-jail is an overlay on the GitHub release tarball
#    (configuration.nix), not a flake input -- no lock step.
sudo nixos-rebuild switch --flake "path:$STAGE#$HOST"

# 3. Witness the two new interpreters are on the system PATH.
echo "== witness =="
command -v perl    && perl    --version | head -n 2 | tail -n 1
command -v python3 && python3 --version

# 4. Confirm the claude-code version overlay took effect. configuration.nix pins
#    claude-code via an overlay, past nixos-26.05's lagging pin. Expect the
#    version that overlay names (its `version =` line is the one home of that
#    number); the build already self-verified the binary hash and ran
#    `claude --version` internally.
command -v claude && claude --version || echo "claude not on PATH"

# 5. Confirm the codex overlay took effect. configuration.nix replaces nixpkgs'
#    source-built codex with upstream's prebuilt static musl binary, because
#    DREAM's seat runs `codex exec --sandbox danger-full-access` inside ai-jail
#    and the CLI moves faster than the channel. Expect the version that overlay
#    names; the build already self-verified the tarball hash and ran
#    `codex --version` through versionCheckHook.
command -v codex && codex --version || echo "codex not on PATH"

# 6. Confirm ai-jail landed on the system PATH (command -v, not a store pin).
command -v ai-jail && ai-jail --version || echo "ai-jail not on PATH"

# 7. Confirm the two other overlay pins answer: agy (antigravity-cli) and
#    cursor-agent (cursor-cli). Expect the versions their overlays name.
command -v agy && agy --version || echo "agy not on PATH"
command -v cursor-agent && cursor-agent --version || echo "cursor-agent not on PATH"

# 8. On the pier (Google Cloud), gemini (gemini-cli) answers too.
if [ "$HOST" = pier ]; then
  command -v gemini && gemini --version || echo "gemini not on PATH"
fi

echo "== rebuild-outer GREEN if perl, python3, claude, codex, ai-jail, agy, and cursor-agent (and gemini on the pier) printed versions above =="

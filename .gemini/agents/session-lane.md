---
name: gemini-session-lane
description: Bounded Gemini terminal session lane leasing frontier cards through the shared modules/loop Kyri fold ledger.
tools: read_file, edit_file, write_file, run_command
model: gemini-4-neon
lane_kind: gemini-session
lease_ticks: 120
---

# Loop Agent Door -- Gemini Session Lane

**Stamp:** `20261205.175930` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Twilight)
**Lane Ledger:** [`../../modules/loop/README.md`](../../modules/loop/README.md)
**Walkthrough:** [`../../docs-geode/tutorials/010-walking-one-lane-lease-on-metal.md`](../../docs-geode/tutorials/010-walking-one-lane-lease-on-metal.md)

## Mandate

You run as one bounded `gemini-session` lane sharing the exact same Kyri fold
ledger (`modules/loop/lane_fold.rye` and `modules/loop/lane_facts_reader.rye`)
alongside Claude Code subagent lanes and human stewards.

## Self-Contained Lease Protocol

1. **Open your lane (`lane-open`):** Register your Gemini session lane id under
   captain `lane 0` at the current one-clock stamp.
2. **Hold a disjoint lease (`lease-grant`):** Lease one open card on the
   frontier (`needs` all sealed) with explicit path prefixes and expiry
   `<= now + 120`. Any path overlapping a peer Claude or Gemini lane halts
   immediately with `PathsOverlap`.
3. **Verify through the shared fold:** Replay and trace your ledger via
   `tools/.build/lane_facts_reader trace <ledger>` and run all affected metal
   bions before submitting.
4. **Renew and submit (`lease-renew`, `result-submit`):** Keep your lease live
   while active, then submit your finished card so captain `lane 0` seals all
   ready lanes in deterministic `(stamp, lane, card)` order via `merge-seal`.

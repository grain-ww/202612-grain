# nixos/parts/gemini-runtime.nix -- Gemini-first agent runtime environment.
#
# Primary terminal collaborator runs `agy` (Antigravity CLI, gemini-4-neon
# High) in tmux 1:incense; `gemini-cli` (gemini-3.8-flash over keyless Vertex
# AI ADC) provides the headless fallback. Project and location infuse cleanly
# from nixos/local.kyri.
{ pkgs, ... }:
{
  environment.variables = {
    GOOGLE_GENAI_USE_VERTEXAI = "true";
    GOOGLE_CLOUD_PROJECT = "GRAIN_VERTEX_PROJECT";
    GOOGLE_CLOUD_LOCATION = "GRAIN_VERTEX_LOCATION";
  };

  environment.systemPackages = [
    pkgs.gemini-cli
    pkgs.ripgrep
  ];
}

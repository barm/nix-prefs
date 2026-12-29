# The command-line tools every Mac gets.
#   nix profile add github:barm/nix-prefs#tools
#   nix profile upgrade tools
{
  description = "The command-line tools every Mac gets";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";
    nix-public.url = "tarball+https://github.com/barm/nix-public/archive/228fbeb4d770b7160eb4cd8f42e55346f80e914fb99ee88f309b9f523a884179.tar.gz";
    nix-public.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, nix-public, ... }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.tools = pkgs.buildEnv {
        name = "tools";
        # The zsh plugins and starship are for ~/.zshrc (everywhere.pkl); pkl is rig's config language.
        paths = with pkgs; [
          git
          vim
          curl
          jq
          pkl
          nix-public.packages.${system}.rig
          starship
          zsh-autosuggestions
          zsh-syntax-highlighting
          zsh-completions
        ];
        pathsToLink = [ "/bin" "/share" ];
      };
    };
}

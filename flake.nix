# The command-line tools every Mac gets.
#   nix profile add github:barm/nix-prefs#tools
#   nix profile upgrade tools
{
  description = "The command-line tools every Mac gets";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";
    nix-public.url = "tarball+https://github.com/barm/nix-public/archive/583e4b2548a975c7f0c2a72b4a87fad0c19af772857343df016625b10db3a0fd.tar.gz";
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

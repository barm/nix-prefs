# The command-line tools every Mac gets.
#   nix profile add github:barm/nix-prefs#tools
#   nix profile upgrade tools
{
  description = "The command-line tools every Mac gets";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";
    nix-public.url = "tarball+https://github.com/barm/nix-public/archive/0fcadf7ebad19bf7efbd3ca188994b80b4133800d5aa070513fc176304dbde5b.tar.gz";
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

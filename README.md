# nix-prefs

My preferences for every Mac I use: the settings in [`everywhere.pkl`](everywhere.pkl) (Dock, keys, trackpad,
Rectangle shortcuts, zsh, ...) and the command-line tools in [`flake.nix`](flake.nix). They are built from the modules
in [nix-public](https://github.com/barm/nix-public) and applied with [rig](https://github.com/barm/rig).

This repo is public: nothing about a particular machine, network, account or employer goes here. That stays in each
Mac's own config, which imports this.

## Set up a Mac

Install [Nix](https://nixos.org/download/), then:

```sh
nix profile add github:barm/nix-prefs#tools
mkdir -p ~/Developer/barm && cd ~/Developer/barm
git clone https://github.com/barm/nix-public.git
git clone https://github.com/barm/nix-prefs.git
```

The two clones must sit next to each other. Then `~/.config/rig/machine.pkl`, with this Mac's differences in it:

```pkl
amends "modulepath:/rig/Machine.pkl"
import "../../Developer/barm/nix-prefs/everywhere.pkl"

resources {
  new everywhere.Everywhere {
    // trackpad { speed = 2 }                    change one value
    // mouse = null                              leave this part alone
    // shell { extra = "export EDITOR=vim" }     more lines for ~/.zshrc
  }
}
```

```sh
rig plan
rig apply
```

## Update

```sh
git -C ~/Developer/barm/nix-public pull && git -C ~/Developer/barm/nix-prefs pull
nix profile upgrade tools
rig plan
rig apply
```

## Moving from nix-public's old profile

The settings and tools used to be in nix-public. Clone this repo as above and pull nix-public, change the import line in
`~/.config/rig/machine.pkl` to the one above, and swap the tools:

```sh
nix profile remove tools && nix profile add github:barm/nix-prefs#tools
```

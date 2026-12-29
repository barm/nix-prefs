# nix-prefs

My preferences for every Mac I use: the settings in [`everywhere.pkl`](everywhere.pkl) (Dock, keys, trackpad,
Rectangle shortcuts, zsh, ...) and the command-line tools in [`flake.nix`](flake.nix). They are applied with
[rig](https://github.com/barm/rig), which also has the modules they use.

This repo is public: nothing about a particular machine, network, account or employer goes here. That stays in each
Mac's own config, which imports this.

## Set up a Mac

Install [Nix](https://nixos.org/download/), then:

```sh
nix profile add github:barm/nix-prefs#tools
mkdir -p ~/Developer/barm && cd ~/Developer/barm
git clone https://github.com/barm/nix-prefs.git
```

Then `~/.config/rig/machine.pkl`, with this Mac's differences in it:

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
git -C ~/Developer/barm/nix-prefs pull
nix profile upgrade tools
rig plan
rig apply
```

## Moving from nix-public's old profile

The settings and tools used to be in nix-public. Swap the tools (this also brings the newer rig that this repo needs),
clone this repo as above, and change the import line in `~/.config/rig/machine.pkl` to the one above:

```sh
nix profile remove tools && nix profile add github:barm/nix-prefs#tools
```

Then the nix-public clone isn't used any more.

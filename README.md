# Nixos config

Here is my personal nix config, in there i use the following feature:

- sops
- home-manager
- plasma-manager
- flake-part
- import-tree

TODO:

- PI AGENT
- nix-darwin
- brave/safari bookmark
- LUKS encryption

### Tree

```bash
.
├── config
│   ├── asserts
│   │   ├── profile_picture.png
│   │   └── wallpaper.jpeg
│   ├── athena-nixos.qcow2
│   ├── darwin
│   ├── flake.lock
│   ├── flake.nix
│   ├── home
│   │   ├── core
│   │   ├── optional
│   │   └── users
│   │       └── guillaume
│   ├── hosts
│   │   ├── ares
│   │   ├── athena
│   │   └── plutus
│   ├── justfile
│   ├── nixos
│   │   ├── core
│   │   ├── optional
│   │   └── users
│   │       └── guillaume
│   ├── README.md
│   └── scripts
│       ├── bootstrap.sh
│       └── deploy.sh
```

## Yubikey

Using the key on another PC
The other machine needs OpenSSH 8.2+ and libfido2 installed. Then plug in the YubiKey and run:

```bash
ssh-keygen -K
```

in the directory where you want to store the key files (typically ~/.ssh/). This pulls the key handle from the YubiKey and writes two files, e.g. id*ed25519_sk_rk*<name> and id*ed25519_sk_rk*<name>.pub. The "private" file isn't a real private key — it's just a handle that's useless without the physical YubiKey

### Sudo

pour le cote sudo yubikey permet d'utilser le u2f

```
pamu2fcfg -opam://yubi -ipam://yubi > /home/<your_user>/.config/Yubico/u2f_keys
```

```nix
pam = {
    sshAgentAuth.enable = true;
    u2f = {
    enable = true;
    settings = {
        cue = true;
        authFile = "/home/guillaume/.config/Yubico/u2f_keys";
        origin = "pam://yubi"; # permet identifer la yubi
        appid = "pam://yubi";
    };
    };
    services = {
    login.u2fAuth = true;
    sudo.u2fAuth = true;
    };
};
```

### LUKS

# TODO: make luks on pc and doc

# TODO: KDE virtual desktop add a row to have a 2x2 square


# 🐭 piper-git-nix

A minimal Nix Flake providing source-based packages for [libratbag](https://github.com/libratbag/libratbag) and [piper](https://github.com/libratbag/piper) built directly from their GitHub `master` branch

This repository helps NixOS users access newer device support files, than the tagged [v0.18](https://github.com/libratbag/libratbag/releases/tag/v0.18) release 

> ⚠️ **Note:** This is a personal side project that I maintain in my free time alongside my studies. The packaged revisions may occasionally lag a few days behind upstream  `master `

---

## 📦 What's Included

* **`libratbag-git`**: `libratbag` package overriding `src` to track the latest GitHub commit.
* **`piper-git`**: `piper` GTK frontend overriding `src` to track the latest GitHub commit.
* **`default`**: A combined output containing both **`libratbag-git`** and **`piper-git`**

---

## 🚀 Usage

### 1. Add to your Flake inputs

In your NixOS configuration's flake.nix`

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    piper-git = {
      url = "git+https://codeberg.org/NixPii/piper-git-nix.git";
      inputs.nixpkgs.follows = "nixpkgs"; # Optional: reuse system nixpkgs
    };
  };

  outputs = { self, nixpkgs, piper-git, ... }: {
    nixosConfigurations.yourHostname = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
      ];
    };
  };
}
```

### 2. Import into a NixOS Module

```nix
{pkgs, inputs, ...}: let
  libratbag-git = inputs.piper-git.packages.${pkgs.stdenv.hostPlatform.system}.libratbag-git;
  piper-git = inputs.piper-git.packages.${pkgs.stdenv.hostPlatform.system}.piper-git;
in {
  services.ratbagd = {
    enable = true;
    package = libratbag-git;
  };

  environment.systemPackages = [
    piper-git
  ];
}
```


## ⁉️ FAQ & Troubleshooting 
### Why does this project exist?**
Upstream releases are tagged relatively infrequently. Because of this, newer mice and other recently supported devices may not be included in the device files shipped with the latest stable release. This flake makes it easier to use newer versions of `libratbag` and `piper` directly from their upstream `master` branches while still managing them through Nix. 
### Why Nix specifically?
Simply put: I use NixOS. Git versions of `libratbag` and `piper` are already easy to obtain on many other Linux distributions. If those packages are outdated, compiling them manually is usually straightforward. On NixOS, replacing the packaged source while keeping everything integrated with the existing NixOS module and package system requires a little more work. This flake provides a convenient and reusable way to do that. 

### Why not use the versions from Nixpkgs?
The versions in Nixpkgs generally follow stable upstream releases. This is preferable for most users, but it can mean that recently added device support is not yet available. Use the Nixpkgs packages when they support your hardware. This flake is mainly intended for users who need changes that have already landed upstream but have not yet appeared in a tagged release. 

### Does this replace the normal `ratbagd` NixOS service?
No. It uses the existing `services.ratbagd` NixOS module and replaces only the package used by the service. 
```nix 
services.ratbagd = { 
	enable = true; 
	package = libratbag-git; 
};
```
### How do I update to the latest packaged revision? 
Update the flake input and rebuild your system: 
```bash 
# If you gave the input a different name in your `flake.nix`, replace `piper-git` with that name.
nix flake update piper-git && sudo nixos-rebuild switch --flake . 

# Or if you use nh the nix helper, and want to build the system with the flake updated 
nh os switch --update 
```  
### Why is the packaged revision a few days behind upstream? 
This is a personal side project that I maintain in my free time alongside my studies. Updates may occasionally lag a few days behind upstream `master`. The flake lock file still pins each update to a specific commit, so builds remain fixed until the input is updated. 
### Piper does not detect my mouse. What should I check? 
First, confirm that `ratbagd` is running and that your device is visible to `libratbag: 
```bash
 systemctl status ratbagd
  ratbagctl list
  ```
 If the device is not listed, check whether support has already been added upstream. Some devices may also require additional udev rules or may not yet be supported by `libratbag`. 
### Is this project officially supported by the Piper or libratbag maintainers? 
No. This is an unofficial community project and is not affiliated with or endorsed by the upstream `piper` or `libratbag` maintainers. Please report packaging or flake-specific problems in this repository. Device-support issues and upstream application bugs should be reported to the appropriate upstream project. And thus will be ignored by this project. 

### 🛠️ Local Development & Testing
If you want to build and test the packages locally before applying them to your system:
```bash
# Clone the repository 
git clone https://codeberg.org/NixPii/piper-git-nix.git && cd ./piper-git-nix

# Build libratbag-git
nix build .#libratbag-git

# Build piper-git
nix build .#piper-git

# Build the combined package
nix build
```


#### 📄 License
This project is licensed under the [MIT License](https://mit-license.org/). Upstream dependencies retain their respective licenses.



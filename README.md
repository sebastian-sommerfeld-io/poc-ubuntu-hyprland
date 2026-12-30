# Hyprland on Ubuntu

This PoC was done on Ubuntu 26.04.1 LTS.

> [!IMPORTANT]
> This repository is only a proof of concept. It is not a finished or supported product.
> 
> Also, [ccoussa717/omarchy-ubuntu](https://github.com/ccoussa717/omarchy-ubuntu) is a very young project, so it is not clear if there are any pitfalls or how (well) it will be maintained in the future. But it did receive (at least some) commits from DHH directly (the creator of Omarchy). So there seems to be some drive behind the project.

## Basic Install

```bash
sudo apt update
sudo apt install -y open-vm-tools-desktop # Specific to VMWare Workstation - other VM providers might need other packages or maybe there is no package at all
sudo apt install -y curl
curl https://raw.githubusercontent.com/sommerfeld-io/configs-homelab/main/configs-homelab/bootstrap/install-basics.sh | bash -

sudo apt update
sudo apt upgrade -y
```

## Omarchy on Ubuntu

> [!CAUTION]
> I did not get this setup to run inside a virtual machine. I tried VMware Workstation. VirtualBox will most likely fail too, because I had problems with Hyprland in both VMware and VirtualBox when I used the official non-Ubuntu (Arch-based) Omarchy directly. A manual Hyprland installation on Ubuntu worked better but still not perfect, altough I did not really put much time and effort into this.

- [ ] Enable 3D features on VM
- [ ] Follow instructions from <https://github.com/ccoussa717/omarchy-ubuntu> - Quick Install Option 1: `curl -fsSL https://raw.githubusercontent.com/ccoussa717/omarchy-ubuntu/ubuntu/install/ubuntu/boot.sh | bash`

### Provision with Ansible

- [ ] Run `ansible playbook ...`
- [ ] Manual Todos
  - [ ] Configure SSH Key on GitHub
  - [ ] Gnome
    - [ ] Set dark mode, Dock config, etc.
    - [ ] Add `~/work`, `~/tmp`, etc. to favorites (in File Manager)
    - [ ] Update file associations in Settings > Applications > Sublime Text
    - [ ] Install GitHub CLI extensions: `gh extension install seachicken/gh-poi`
  - [ ] Omarchy
    - [ ] ???

After installation, select your username on Ubuntu’s login screen, click the gear icon, and choose **Omarchy**.

> [!NOTE]
> The following tasks need to be done to be able to run the playbook with omarchy customizations. These steps are still todo and not done yet. 

- [ ] Setup in this repo
  - [ ] Inside an `ansible` folder
    - [ ] Use ansible-roles-collection as git submodule
    - [ ] For Ansible Omarchy Customizations: Updates on the Ansible Roles needed? Move Roles from configs-homelab into ansible-roles-collection and make sure they support Arch and Ubuntu ???
    - [ ] Setup Ansible Playbook to run locally inside the VM
- Still to Decide
  - [ ] Clone Repos from GitHub?
  - [ ] Grafana Cloud Agents?

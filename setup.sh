#!/usr/bin/bash

which yay || bash <(curl -s https://dot.6ca.me/yay.sh)
which zsh || bash <(curl -s https://dot.6ca.me/zsh.sh)

export LANG=C

yay -S --noconfirm --needed \
helix yazi chezmoi btop \
greetd-drmgreet-git fbgrab bcon polkit keyd \
ffmpeg imagemagick 7zip resvg \
jq fd ripgrep fzf \
fcitx5 fcitx5-skk skk-emoji-jisyo \
pipewire-jack wireplumber \
otf-monaspace noto-fonts noto-fonts-emoji noto-fonts-cjk \
fastfetch \
npm \
hyprland xdg-desktop-portal-hyprland \
umbriel xdg-desktop-portal-umbriel \
foot firefox fcitx5-gtk fcitx5-qt \
qt5-wayland qt6-wayland qt5ct qt6ct \
luciole gvfs \
gvfs-smb ntfs-3g \
git-delta \
wl-clipboard \
mpv mpv-mpris \
zip unzip \
bibata-cursor-git \
lsplug platformio-core platformio-core-udev python-pip \
noctalia wl-mirror gpu-screen-recorder ddcutil power-profiles-daemon upower adw-gtk-theme \
cups system-config-printer

# thunar gvfs tumbler ffmpegthumbnailer thunar-media-tags-plugin \

chezmoi apply||chezmoi init mcbeeringi -a

(chezmoi cd && sudo cp -r root/* /)

# for tty2~6 (autovt)
sudo ln -s /usr/lib/systemd/system/bcon@.service /etc/systemd/system/autovt@tty2.service
sudo ln -s /usr/lib/systemd/system/bcon@.service /etc/systemd/system/autovt@tty3.service

sudo systemctl enable greetd keyd avahi-daemon cups

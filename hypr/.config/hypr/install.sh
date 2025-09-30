print_header() {
  echo "======================================================"
  echo " Hyprland Dependencies Installer"
  echo "======================================================"
  echo
}

sudo pacman -Syu --noconfirm grim slurp swappy jq swaylock playerctl brightnessctl dolphin eww-wayland jq socat waybar swww impala
hyprlock hypridle
# Install the main application
yay -S anyrun

# Install some popular plugins
yay -S anyrun-plugins

sudo pacman -S cliphist wofi 
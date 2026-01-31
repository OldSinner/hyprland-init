#!/bin/bash
# install-packages-aur.sh
base-devel git
set -e

# Kolory
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Funkcje
info() { echo -e "${GREEN}[INFO]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }

# Sprawdzenie pacman
if ! command -v pacman &> /dev/null; then
    error "Ten skrypt wymaga Arch Linux lub pochodnej z pacman!"
    exit 1
fi

# Aktualizacja
info "Aktualizacja systemu..."
sudo pacman -Syu --noconfirm

# Lista pakietów z oficjalnych repozytoriów
PACMAN_PACKAGES=(
   hyprland
   mesa vulkan-intel
   xdg-desktop-portal-hyprland
   qt5-wayland qt6-wayland
   glfw-wayland
   gtk3
   gtk4
   wayland
   ttf-font-awesome ttf-jetbrains-mono noto-fonts
   xdg-user-dirs xdg-utils
   qt5ct qt6ct
   wl-clipboard
   kanshi  
)

# Lista pakietów z AUR (jeśli yay jest dostępny)
AUR_PACKAGES=(

)

# Instalacja z oficjalnych repozytoriów
info "Instalacja pakietów z oficjalnych repozytoriów..."
sudo pacman -S --needed --noconfirm "${PACMAN_PACKAGES[@]}"

# Sprawdzenie czy yay jest dostępny
if command -v yay &> /dev/null; then
    info "Znaleziono yay, instalacja pakietów z AUR..."
    yay -S --needed --noconfirm "${AUR_PACKAGES[@]}"
else
    warning "yay nie jest zainstalowany. Instalacja yay AUR."
    git clone https://aur.archlinux.org/yay.git
    cd yay
    makepkg -si
fi

if command -v yay &> /dev/null; then
    info "Znaleziono yay, instalacja pakietów z AUR..."
    yay -S --needed --noconfirm "${AUR_PACKAGES[@]}"
fi

# Czyszczenie
info "Czyszczenie niepotrzebnych pakietów..."
sudo pacman -Sc --noconfirm

info "Instalacja zakończona!"

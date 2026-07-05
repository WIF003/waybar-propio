#!/bin/bash

# 1. Repositorios oficiales (Pacman)
# Requiere: sudo pacman -S pacman-contrib
pacman=$(checkupdates 2>/dev/null | wc -l)

# 2. AUR (Yay)
# yay -Qua lista solo paquetes de AUR actualizables
yay_count=$(yay -Qua 2>/dev/null | wc -l)

# 3. Flatpak
flatpak=$(flatpak remote-ls --app --updates 2>/dev/null | wc -l)

# Suma total
total=$((pacman + yay_count + flatpak))

# Salida para Waybar
if [ "$total" -gt 0 ]; then
    echo " $total"  # Icono Pacman + Número
else
    echo ""        # Icono Check (todo actualizado)
fi   

#!/bin/bash

echo "== Przywracanie sterownika nouveau =="

# 1. Usunięcie blacklistu nouveau
if [ -f /etc/modprobe.d/blacklist-nouveau.conf ]; then
    echo "Usuwam /etc/modprobe.d/blacklist-nouveau.conf..."
    sudo rm /etc/modprobe.d/blacklist-nouveau.conf
else
    echo "Blacklist nouveau nie istnieje — pomijam."
fi

# 2. Usunięcie pozostałych plików blokujących nouveau
if [ -f /etc/modprobe.d/nvidia-blacklists-nouveau.conf ]; then
    echo "Usuwam dodatkowy blacklist nouveau..."
    sudo rm /etc/modprobe.d/nvidia-blacklists-nouveau.conf
fi

# 3. Usunięcie sterownika NVIDIA (jeśli jest)
echo "== Sprawdzanie czy sterownik NVIDIA jest zainstalowany =="
if dkms status | grep -q nvidia; then
    echo "Usuwam NVIDIA DKMS..."
    sudo dkms remove -m nvidia -v 340.108 --all 2>/dev/null
else
    echo "Nie znaleziono modułu DKMS NVIDIA — pomijam."
fi

# 4. Regeneracja initramfs
echo "== Aktualizacja initramfs =="
sudo update-initramfs -u

# 5. Usuwanie konfiguracji X.org NVIDIA
if [ -f /etc/X11/xorg.conf ]; then
    echo "Usuwam /etc/X11/xorg.conf (NVIDIA)..."
    sudo rm /etc/X11/xorg.conf
fi

echo "== PRZYWRÓCONO USTAWIENIA DOMYŚLNE =="
echo "== Aby powrócić do nouveau, wykonaj restart: sudo reboot =="

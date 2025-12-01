#!/bin/bash
echo "== Wyłączanie nouveau =="
sudo tee /etc/modprobe.d/blacklist-nouveau.conf <<EOF
blacklist nouveau
options nouveau modeset=0
EOF

echo "== Aktualizacja initramfs =="
sudo update-initramfs -u

echo "== Instalacja pakietów build/DKMS =="
sudo apt update
sudo apt install -y build-essential dkms linux-headers-$(uname -r) wget

echo "== Pobieranie instalatora 340.xx =="
wget https://raw.githubusercontent.com/mboyd1/nvidia-340xx-kernel-6.x/master/nvidia-340xx-installer.sh -O nvidia340.sh
chmod +x nvidia340.sh

echo "== Instalacja sterownika NVIDIA 340.xx =="
sudo ./nvidia340.sh

echo "== Gotowe. Zrestartuj system: sudo reboot =="

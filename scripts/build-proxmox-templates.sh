#!/usr/bin/env bash
set -e

STORAGE="local-lvm"

# Template 802: AlmaLinux 9 (SATA)
wget -O /tmp/alma9.qcow2 "https://almalinux.org"
qm create 802 --name "alma9-sata" --memory 2048 --cores 2 --cpu host --net0 virtio,bridge=vmbr0
qm importdisk 802 /tmp/alma9.qcow2 "$STORAGE"
qm set 802 --scsihw virtio-scsi-pci --scsi0 "${STORAGE}:vm-802-disk-0"
qm set 802 --ide2 "${STORAGE}:cloudinit"
qm set 802 --boot c --bootdisk scsi0
qm set 802 --serial0 socket --vga serial0
qm set 802 --agent enabled=1
qm template 802
rm -f /tmp/alma9.qcow2

# Template 801: Alpine Linux 3.25 (SATA)
wget -O /tmp/alpine.qcow2 "https://alpinelinux.org"
qm create 801 --name "alpine-sata" --memory 512 --cores 1 --cpu host --net0 virtio,bridge=vmbr0
qm importdisk 801 /tmp/alpine.qcow2 "$STORAGE"
qm set 801 --scsihw virtio-scsi-pci --scsi0 "${STORAGE}:vm-801-disk-0"
qm set 801 --ide2 "${STORAGE}:cloudinit"
qm set 801 --boot c --bootdisk scsi0
qm set 801 --serial0 socket --vga serial0
qm set 801 --agent enabled=1
qm template 801
rm -f /tmp/alpine.qcow2

terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.71.0" # Una de las versiones más estables y modernas de la serie 0.x
    }
  }
}

provider "proxmox" {
  endpoint = "https://192.168.1.2:8006/" # Nota que aquí se usa 'endpoint' y termina en /
  api_token = var.proxmox_api_token # <- Aquí llamamos a la variable
  insecure  = true
}

resource "proxmox_virtual_environment_vm" "kali_linux_vm" {
  name        = "kali-security-lab"
  description = "Managed by Terraform - DEV"
  tags        = ["kali", "security", "dev"]
  node_name   = "prox001" # Asegúrate de que coincida con el nombre real de tu nodo (¿prox001 o pve-thinkpad?)
  vm_id       = 301

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 4096
  }

  # Disco principal en local-lvm (Correcto)
  disk {
    datastore_id = "local-lvm"
    file_format  = "raw"
    interface    = "scsi0"
    size         = 40
  }

  # CORRECCIÓN: Apuntamos la inicialización también a local-lvm
  initialization {
    datastore_id = "local-lvm" 
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  # Lector de CD-ROM apuntando a la ISO que está en 'local'
  cdrom {
    file_id   = "local:iso/kali-linux-2026.1-live-amd64.iso"
    interface = "ide0"
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  on_boot = true
}
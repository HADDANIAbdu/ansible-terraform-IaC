variable "vms" {
  description = "Définition des machines virtuelles du cluster K3s"
  default = {
    "master-1" = { ip = "192.168.20.10", disk = "22G", ram = 2048, cores = 2 }
    "master-2" = { ip = "192.168.20.11", disk = "22G", ram = 2048, cores = 2 }
    "master-3" = { ip = "192.168.20.12", disk = "22G", ram = 2048, cores = 2 }
    "worker-1" = { ip = "192.168.20.20", disk = "23G", ram = 3072, cores = 3 }
    "worker-2" = { ip = "192.168.20.21", disk = "23G", ram = 3072, cores = 3 }
    "runner"   = { ip = "192.168.20.30", disk = "23G", ram = 1024, cores = 3 }
  }
}

resource "proxmox_vm_qemu" "k8s_cluster_and_runner" {
  for_each = var.vms
  name = each.key
  target_node = "ensibs-cl-02"
  clone_id = 8000
  scsihw = "virtio-scsi-pci"
  pool = "DSO-TP-Gr18"

  memory = each.value.ram
  agent = 1

  cpu {
    cores = each.value.cores
  }

  disk {
    slot = "scsi0"
    type = "disk"
    size = each.value.disk
    storage = "Disk4"
    discard = true
  }

  disk {
    slot = "ide2"
    type = "cloudinit"
    storage = "Disk4"
  }

  serial {
    id = 0
    type = "socket"
  }

  vga {
    type = "serial10"
  }

  network {
    id = 0
    model = "virtio"
    bridge = "vmbr5018"
  }

  full_clone = true
}
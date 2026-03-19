resource "proxmox_virtual_environment_vm" "ubuntu_nodes" {
  for_each = var.vms

  name      = each.key
  node_name = each.value.target_node 
  vm_id     = each.value.id
  
  tags = [
    "terraform", 
    "managed-by-ansible", 
    length(regexall("k8s", each.key)) > 0 ? "k8s" : "nexus"
  ]

  agent { 
    enabled = false 
  }

  cpu {
    cores = each.value.cpu
    type  = "host"
  }

  memory {
    dedicated = each.value.ram
  }

  network_device {
    bridge  = "vmbr0"
    vlan_id = each.value.vlan
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = "ISO_Storage:iso/noble-server-cloudimg-amd64.img"
    interface    = "virtio0"
    size         = each.value.disk
    file_format  = "raw"
  }

  initialization {
    datastore_id = "local-lvm"
    interface    = "scsi0"

    ip_config {
      ipv4 {
        address = "${each.value.ip}/24"
        gateway = "192.168.${split(".", each.value.ip)[2]}.1"
      }
    }

    dns {
      servers = each.value.dns != null ? [each.value.dns] : ["192.168.${split(".", each.value.ip)[2]}.1"]
    }

    user_account {
      keys     = [var.ssh_public_key]
      username = "ubuntu"
    }
  }
}
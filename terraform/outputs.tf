# Génère automatiquement le fichier inventory.ini dans le dossier ansible
resource "local_file" "ansible_inventory" {
  filename = "../ansible/inventory.ini"
  content  = <<-EOT
    [all:vars]
    ansible_user=ubuntu
    ansible_ssh_private_key_file=~/.ssh/id_ed25519
    ansible_ssh_common_args='-o StrictHostKeyChecking=no'

    [ubuntu_vms]
    %{for name, config in var.vms~}
    ${name} ansible_host=${config.ip}
    %{endfor~}
  EOT
}

output "vm_ips" {
  value = { for k, v in proxmox_virtual_environment_vm.ubuntu_nodes : k => v.ipv4_addresses }
}

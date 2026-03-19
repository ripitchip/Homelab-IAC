resource "null_resource" "run_ansible" {
  depends_on = [
    local_file.ansible_inventory,
    proxmox_virtual_environment_vm.ubuntu_nodes
  ]

  triggers = {
    # Run whenever the inventory changes
    inventory_content = local_file.ansible_inventory.content_base64
  }

  provisioner "local-exec" {
    working_dir = "${path.module}/../ansible"
    command     = <<EOT
      # Wait a bit for VMs to be ready (optional, better handled by wait_for_connection in playbook if reachable)
      sleep 30
      
      # Run Ansible Playbook
      ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i inventory.ini playbook.yml
    EOT
  }
}

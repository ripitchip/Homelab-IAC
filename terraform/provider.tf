provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = true

  ssh {
    agent       = false
    username    = "root"
    private_key = file("/home/vscode/.ssh/id_ed25519")

    node {
      name    = var.proxmox_node
      address = "192.168.2.10"
    }
  }
}

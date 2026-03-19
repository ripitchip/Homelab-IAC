variable "proxmox_endpoint" { type = string }
variable "proxmox_api_token" {
  type      = string
  sensitive = true
}
variable "proxmox_node" {
  type    = string
  default = "node1"
}
variable "ssh_public_key" { type = string }

variable "vms" {
  type = map(object({
    id   = number
    cpu  = number
    ram  = number
    ip   = string
    dns  = optional(string)
    vlan = number
    disk = number  
    target_node = string
  }))
}
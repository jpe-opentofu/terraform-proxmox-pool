resource "proxmox_virtual_environment_pool" "pools" {
  for_each = var.pools

  pool_id = each.key
  comment = each.value.comment

  lifecycle {
    create_before_destroy = true
  }
}

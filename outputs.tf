output "pool_ids" {
  description = "Map of created pool IDs"
  value       = { for key, pool in proxmox_virtual_environment_pool.pools : key => pool.pool_id }
}

output "pools" {
  description = "Created pools information"
  value = {
    for key, pool in proxmox_virtual_environment_pool.pools : key => {
      id      = pool.pool_id
      comment = pool.comment
    }
  }
}

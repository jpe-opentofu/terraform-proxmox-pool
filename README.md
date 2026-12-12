# Proxmox Resource Pool Module

This module creates one Proxmox VE resource pool per key in the `pools`
input using the `bpg/proxmox` provider, and exports pool IDs and comments.

## Usage

```hcl
module "pools" {
  source = "git::https://github.com/jpe-opentofu/terraform-proxmox-pool.git?ref=v0"

  environment = "example"
  pools = {
    web = {}
    db  = { comment = "Database workloads" }
  }
}
```

Terraform Registry form:

```hcl
module "pools" {
  source  = "jpe-opentofu/proxmox-pool/proxmox"
  version = "0.1.0"

  environment = "example"
  pools = {
    web = {}
    db  = { comment = "Database workloads" }
  }
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| terraform | >= 1.6 |
| proxmox | >= 0.125.0 |

## Providers

| Name | Version |
| ---- | ------- |
| proxmox | >= 0.125.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [proxmox_virtual_environment_pool.pools](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/virtual_environment_pool) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| environment | Environment name for resource tagging | `string` | `"homelab"` | no |
| pools | Map of resource pools to create | ```map(object({ comment = optional(string, "Terraform managed pool") }))``` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| pool\_ids | Map of created pool IDs |
| pools | Created pools information |
<!-- END_TF_DOCS -->

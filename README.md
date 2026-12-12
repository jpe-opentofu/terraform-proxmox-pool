# Proxmox Resource Pool Module

> [!WARNING]
> Deprecated. This module wraps a single resource type, `proxmox_virtual_environment_pool`. Declare that resource directly in
> your configuration instead, with a `moved` block from this module's address to keep state. See
> [When to write a module](https://developer.hashicorp.com/terraform/language/modules/develop).

This module creates one Proxmox VE resource pool per key in the `pools`
input using the `bpg/proxmox` provider, and exports pool IDs and comments.

## Usage

```hcl
module "pools" {
  source = "git::https://github.com/jpe-opentofu/terraform-proxmox-pool.git?ref=v0"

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
| pools | Map of resource pools to create | ```map(object({ comment = optional(string, "Terraform managed pool") }))``` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| pool\_ids | Map of created pool IDs |
| pools | Created pools information |
<!-- END_TF_DOCS -->

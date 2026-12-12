# Proxmox Resource Pool Module

This module creates one Proxmox VE resource pool per key in the `pools` input using the `bpg/proxmox` provider, and exports pool IDs and comments.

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
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6 |
| <a name="requirement_proxmox"></a> [proxmox](#requirement\_proxmox) | >= 0.125.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_proxmox"></a> [proxmox](#provider\_proxmox) | >= 0.125.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [proxmox_virtual_environment_pool.pools](https://registry.terraform.io/providers/bpg/proxmox/latest/docs/resources/virtual_environment_pool) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment name for resource tagging | `string` | `"homelab"` | no |
| <a name="input_pools"></a> [pools](#input\_pools) | Map of resource pools to create | <pre>map(object({<br/>    comment = optional(string, "Terraform managed pool")<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_pool_ids"></a> [pool\_ids](#output\_pool\_ids) | Map of created pool IDs |
| <a name="output_pools"></a> [pools](#output\_pools) | Created pools information |
<!-- END_TF_DOCS -->

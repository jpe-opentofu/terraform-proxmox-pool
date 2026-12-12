mock_provider "proxmox" {}

run "default_comment" {
  command = plan

  variables {
    pools = {
      web = {}
    }
  }

  assert {
    condition     = proxmox_virtual_environment_pool.pools["web"].comment == "Terraform managed pool"
    error_message = "A pool without an explicit comment should use the optional attribute default."
  }
}

run "explicit_comment" {
  command = plan

  variables {
    pools = {
      web = {
        comment = "Web workloads"
      }
    }
  }

  assert {
    condition     = proxmox_virtual_environment_pool.pools["web"].comment == "Web workloads"
    error_message = "An explicit pool comment should be preserved."
  }
}

run "pool_id_output_keys" {
  command = plan

  variables {
    pools = {
      web = {}
      db  = {}
    }
  }

  assert {
    condition     = toset(keys(output.pool_ids)) == toset(["web", "db"])
    error_message = "The pool_ids output should contain the input pool IDs."
  }
}

run "invalid_pool_id" {
  command = plan

  variables {
    pools = {
      "invalid/id" = {}
    }
  }

  expect_failures = [var.pools]
}

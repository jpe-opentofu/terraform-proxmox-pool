module "pools" {
  source = "../../"

  environment = "example"
  pools = {
    web = {}
    db  = { comment = "Database workloads" }
  }
}

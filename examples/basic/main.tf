module "pools" {
  source = "../../"

  pools = {
    web = {}
    db  = { comment = "Database workloads" }
  }
}

# acc is offline: only the database is kept, so its data survives. The api,
# generation, daily_cron, monitoring and frontend modules were removed from
# this root to destroy everything publicly reachable. To bring acc back,
# follow docs/runbooks/acc-offline.md.
module "database" {
  source = "../../modules/database"

  project_name = var.project_name
  environment  = var.environment
}

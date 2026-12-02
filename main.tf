
module "network" {
  source = "./modules/network"

  project_name = var.project_name
}

module "security" {
  source       = "./modules/security"
  project_name = var.project_name
  vpc_id       = module.network.vpc_id
}

module "compute" {
  source = "./modules/compute"

  project_name = var.project_name

  vpc_id = module.network.vpc_id

  public_subnet_ids = module.network.public_subnet_ids

  app_subnet_ids = module.network.app_subnet_ids

  alb_sg_id = module.security.load_balancer_sg_id

  app_sg_id = module.security.app_sg_id

  instance_type = "t3.micro"
}

module "database" {
  source = "./modules/database"

  project_name = var.project_name

  db_subnet_ids = module.network.db_subnet_ids

  db_sg_id = module.security.database_sg_id

  db_name = "appdb"

  db_username = "dbadmin"

  db_password = var.db_password

  db_instance_class = "db.t3.micro"
}

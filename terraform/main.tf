module "vpc" {
  source      = "./modules/vpc"
  name_prefix = var.name_prefix
  az = var.az_list 
}
module "sg" {
  source       = "./modules/sg"
  name_prefix  = var.name_prefix
  allowed_cidr = [var.allowed_cidr]
  vpc_id = module.vpc.vpc_id
}

module "rds" {
  source      = "./modules/rds"
  db_username = var.db_username
  db_password = var.db_password
  db_name     = var.name_prefix
  sg_id       = module.sg.sg_id
  subnet_ids = [module.vpc.public_subnet_a_id, module.vpc.public_subnet_b_id]
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}
output "rds_port" {
  value = module.rds.rds_port
}


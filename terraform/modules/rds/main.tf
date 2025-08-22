# RDS instance (LAB: publicly accessible for quick testing)
resource "aws_db_instance" "postgres" {
  depends_on = [ aws_db_subnet_group.db_subnet_group ]
  identifier                 = "rds-lab-postgres"
  engine                     = "postgres"
  engine_version             = "16.4"
  instance_class             = "db.t4g.micro"   # burstable, cheap lab class (ARM/Graviton)
  allocated_storage          = 20               # GB
  storage_type               = "gp2"
  username                   = var.db_username
  password                   = var.db_password
  db_name                    = var.db_name
  port                       = 5432
  publicly_accessible        = true             # LAB ONLY
  backup_retention_period    = 1                # minimal retention for lab
  delete_automated_backups   = true
  skip_final_snapshot        = true             # LAB ONLY; DON'T DO THIS IN PROD
  auto_minor_version_upgrade = true
  monitoring_interval        = 0               # basic monitoring (0 disables enhanced)
  vpc_security_group_ids     = [var.sg_id]
  db_subnet_group_name        = aws_db_subnet_group.db_subnet_group.name
  

}
resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "lab-db-subnet-group"
  subnet_ids = var.subnet_ids

  tags = {
    Name = "lab-db-subnet-group"
  }
}



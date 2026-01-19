resource "aws_db_instance" "postgres" {
  identifier        = var.db_identifier
  allocated_storage = 20
  storage_type      = "gp2"
  engine            = "postgres"
  engine_version    = "16.11"
  instance_class    = var.instance_class
  username          = "postgres"


  password = data.aws_ssm_parameter.db_password.value

  parameter_group_name = "default.postgres16"
  skip_final_snapshot  = true
  publicly_accessible  = true
}
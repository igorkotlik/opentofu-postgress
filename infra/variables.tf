variable "aws_region" {
  description = "Region AWS, w którym tworzymy zasoby"
  type        = string
  default     = "eu-central-1"
}

variable "instance_class" {
  description = "Typ instancji RDS (db.t3.micro jest w Free Tier)"
  type        = string
  default     = "db.t3.micro"
}

variable "db_identifier" {
  description = "Nazwa identyfikacyjna bazy danych w AWS"
  type        = string
  default     = "postgres-db"
}

variable "ssm_password_path" {
  description = "Ścieżka do hasła w SSM Parameter Store"
  type        = string
  default     = "/prod/postgres/password"
}
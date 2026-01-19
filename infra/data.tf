data "aws_ssm_parameter" "db_password" {
  name            = "/prod/postgres/db_password"
  with_decryption = true
}
variable "aws_region" {
  type    = string
  default = "us-west-2"
}

variable "vpc_id" {
  type    = string
  default = "vpc-0f3391e84c4f0ce79"
}

variable "subnet_ids" {
  type = list(string)
  default = [
    "subnet-09a5205170294f953",
    "subnet-0ad2a482ea544e2eb",
    "subnet-0e9b83d84add160b2",
  ]
}

variable "security_group_id" {
  type    = string
  default = "sg-029e806f4c96bd706"
}

variable "redshift_jdbc_url" {
  type    = string
  default = "jdbc:redshift://recupe-workgroup.136279434049.us-west-2.redshift-serverless.amazonaws.com:5439/recupe"
}

variable "redshift_db_user" {
  type    = string
  default = "recupe"
}

variable "redshift_db_password" {
  type      = string
  default   = "Devopsrecupe#123"
  sensitive = true
}

variable "rds_endpoint" {
  type    = string
  default = "recupe-qa-2025-11-05.c7ra6ugkdz52.us-west-2.rds.amazonaws.com"
}

variable "rds_db_name" {
  type    = string
  default = "recupevone"
}

variable "rds_db_user" {
  type    = string
  default = "plethypsqlvone"
}

variable "rds_db_password" {
  type      = string
  default   = "devopsRecupe#20251110"
  sensitive = true
}

variable "s3_bucket_name" {
  type    = string
  default = "recupe-glue-artifacts-136279434049"
}

variable "glue_script_s3_key" {
  type    = string
  default = "glue-scripts/etl_rds_to_redshift.py"
}

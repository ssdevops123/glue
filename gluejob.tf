resource "aws_glue_job" "etl_rds_to_redshift" {
  name     = "recupe-etl-rds-to-redshift"
  role_arn = aws_iam_role.glue_service_role.arn

  command {
    name            = "glueetl"
    python_version  = "3"
    script_location = "s3://${aws_s3_bucket.glue_bucket.bucket}/${var.glue_script_s3_key}"
  }

  default_arguments = {
    "--job-language" = "python"
    "--TempDir"      = "s3://${aws_s3_bucket.glue_bucket.bucket}/tmp/"
  }

  glue_version = "4.0"
  max_capacity = 2
  max_retries  = 1
}

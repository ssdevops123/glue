output "glue_crawler_role" {
  value = aws_iam_role.glue_crawler_role.arn
}

output "glue_catalog_rds_database" {
  value = aws_glue_catalog_database.rds_catalog_db.name
}

output "glue_catalog_redshift_database" {
  value = aws_glue_catalog_database.redshift_catalog_db.name
}

output "glue_crawler_rds_name" {
  value = aws_glue_crawler.rds_crawler.name
}

output "glue_crawler_redshift_name" {
  value = aws_glue_crawler.redshift_crawler.name
}

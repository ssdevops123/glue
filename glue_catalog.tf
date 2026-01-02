resource "aws_glue_catalog_database" "rds_catalog_db" {
  name = "recupe_rds_catalog"
}

resource "aws_glue_catalog_database" "redshift_catalog_db" {
  name = "recupe_redshift_catalog"
}

resource "aws_glue_crawler" "rds_crawler" {
  name          = "recupe-rds-crawler"
  role          = aws_iam_role.glue_crawler_role.arn
  database_name = aws_glue_catalog_database.rds_catalog_db.name

  jdbc_target {
    connection_name = aws_glue_connection.rds_postgres.name
    path            = "recupevone/%"
  }
}

resource "aws_glue_crawler" "redshift_crawler" {
  name          = "recupe-redshift-crawler"
  role          = aws_iam_role.glue_crawler_role.arn
  database_name = aws_glue_catalog_database.redshift_catalog_db.name

  jdbc_target {
    connection_name = aws_glue_connection.redshift_jdbc.name
    path            = "recupe/%"
  }
}

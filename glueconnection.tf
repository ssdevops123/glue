resource "aws_glue_connection" "rds_postgres" {
  name = "recupe-rds-connection"

  connection_properties = {
    JDBC_CONNECTION_URL = "jdbc:postgresql://${var.rds_endpoint}:5432/${var.rds_db_name}"
    USERNAME            = var.rds_db_user
    PASSWORD            = var.rds_db_password
  }

  physical_connection_requirements {
    security_group_id_list = [var.security_group_id]
    subnet_id              = element(var.subnet_ids, 0)
  }
}

resource "aws_glue_connection" "redshift_jdbc" {
  name = "recupe-redshift-connection"

  connection_properties = {
    JDBC_CONNECTION_URL = var.redshift_jdbc_url
    USERNAME            = var.redshift_db_user
    PASSWORD            = var.redshift_db_password
  }

  physical_connection_requirements {
    security_group_id_list = [var.security_group_id]
    subnet_id              = element(var.subnet_ids, 0)
  }
}

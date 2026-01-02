resource "aws_s3_bucket" "glue_bucket" {
  bucket = var.s3_bucket_name
}

resource "aws_s3_bucket_public_access_block" "block_public" {
  bucket = aws_s3_bucket.glue_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.glue_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_object" "glue_script" {
  bucket  = aws_s3_bucket.glue_bucket.id
  key     = var.glue_script_s3_key
  content = file("${path.module}/glue_job.py")
  etag    = filemd5("${path.module}/glue_job.py")
}

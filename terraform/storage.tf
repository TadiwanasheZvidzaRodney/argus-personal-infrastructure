# No existing AWS resource is adopted. All resources below are opt-in.
resource "aws_s3_bucket" "workload" {
  count         = var.create_bucket ? 1 : 0
  bucket        = var.bucket_name
  force_destroy = false
  lifecycle {
    prevent_destroy = true
    precondition {
      condition     = var.bucket_name != null && var.bucket_name != ""
      error_message = "Set an explicit NEW bucket name before opting into creation."
    }
  }
}

resource "aws_s3_bucket_public_access_block" "workload" {
  count                   = var.create_bucket ? 1 : 0
  bucket                  = aws_s3_bucket.workload[0].id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "workload" {
  count  = var.create_bucket ? 1 : 0
  bucket = aws_s3_bucket.workload[0].id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_versioning" "workload" {
  count  = var.create_bucket ? 1 : 0
  bucket = aws_s3_bucket.workload[0].id
  versioning_configuration {
    status = "Enabled"
  }
}

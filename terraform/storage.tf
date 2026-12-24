resource "aws_s3_bucket" "greengrid_storage" {
  count = var.create_storage_bucket ? 1 : 0

  bucket = var.storage_bucket_name

  tags = {
    Name = "${var.project_name}-storage"
  }

  lifecycle {
    precondition {
      condition = (
        var.storage_bucket_name != null &&
        length(trimspace(coalesce(var.storage_bucket_name, ""))) > 0
      )

      error_message = "Provide a unique storage_bucket_name."
    }
  }
}


# ==========================================
# BLOCK PUBLIC ACCESS
# ==========================================

resource "aws_s3_bucket_public_access_block" "storage_security" {
  count = var.create_storage_bucket ? 1 : 0

  bucket = aws_s3_bucket.greengrid_storage[0].id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


# ==========================================
# BUCKET VERSIONING
# ==========================================

resource "aws_s3_bucket_versioning" "storage_versioning" {
  count = var.create_storage_bucket ? 1 : 0

  bucket = aws_s3_bucket.greengrid_storage[0].id

  versioning_configuration {
    status = "Enabled"
  }
}


# ==========================================
# STORAGE ENCRYPTION
# ==========================================

resource "aws_s3_bucket_server_side_encryption_configuration" "storage_encryption" {
  count = var.create_storage_bucket ? 1 : 0

  bucket = aws_s3_bucket.greengrid_storage[0].id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
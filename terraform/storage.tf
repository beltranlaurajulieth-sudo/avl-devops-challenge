
resource "aws_s3_bucket" "backups" {
  bucket        = "avl-traccar-backups-${var.environment}"
  force_destroy = true

  tags = {
    Name        = "AVL Traccar Backups"
    Environment = var.environment
    Project     = "AVL DevOps Challenge"
    ManagedBy   = "Terraform"
  }
}

resource "aws_s3_bucket_versioning" "backups" {
  bucket = aws_s3_bucket.backups.id

  versioning_configuration {
    status = "Enabled"
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "zohort_bucket" {
  bucket = "zohort-devops-vindhya"

  versioning {
    enabled = true
  }

  tags = {
    Name        = "Zohort DevOps Bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket_public_access_block" "block_public_access" {
  bucket = aws_s3_bucket.zohort_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

output "bucket_name" {
  value = aws_s3_bucket.zohort_bucket.bucket
  description = "The name of the S3 bucket"
}

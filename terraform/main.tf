provider "aws" {
  region = "us-east-1"
}

# INTENTIONAL VULNERABILITY: Unencrypted EBS volume
resource "aws_ebs_volume" "unencrypted_volume" {
  availability_zone = "us-east-1a"
  size              = 40
  
  # Missing: encrypted = true
  tags = {
    Name = "unencrypted_volume"
  }
}

# INTENTIONAL VULNERABILITY: S3 bucket with public access
resource "aws_s3_bucket" "insecure_bucket" {
  bucket = "devsecops-insecure-bucket-demo"
  
  # Missing: versioning
  # Missing: server-side encryption
}

resource "aws_s3_bucket_public_access_block" "insecure_bucket_access" {
  bucket = aws_s3_bucket.insecure_bucket.id

  # INTENTIONAL VULNERABILITY: Allowing public access
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# INTENTIONAL VULNERABILITY: Security Group open to the world
resource "aws_security_group" "open_sg" {
  name        = "open_sg"
  description = "Security group open to the world"
  vpc_id      = "vpc-12345678" # Dummy VPC ID

  ingress {
    description      = "SSH from anywhere"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"] # HIGH Severity tfsec alert
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.40.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "ibmbucket" {
  bucket = "ibmbucket12383"

 tags = {
    Name = "ibmbucketatul"
    Environment = "Developer"
 }
}

resource "aws_s3_bucket_ownership_controls" "ibmbucket" {
  bucket = aws_s3_bucket.ibmbucket.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_acl" "ibmbucket_acl" {
  bucket = aws_s3_bucket.ibmbucket.id
  acl    = "private"
  depends_on = [aws_s3_bucket_ownership_controls.ibmbucket]
}

resource "aws_iam_user" "AtulIBM" {
  name = "AtulIBM"
  tags = {
    Account = "Barclays"
    Location = "Pune"
 }
}

resource "aws_iam_group" "IBMISL" {
  name = "IBMISL"
}

resource "aws_iam_user_group_membership" "LabForDSA" {
  user = aws_iam_user.AtulIBM.name
  groups = [aws_iam_group.IBMISL.name]
}
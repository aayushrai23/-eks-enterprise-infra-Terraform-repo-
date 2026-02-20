terraform {
  backend "s3" {
    bucket         = "eks-enterprise-tf-state-1234567890"   # your bucket
    key            = "prod/networking.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "eks-enterprise-lock"
    encrypt        = true
  }
}

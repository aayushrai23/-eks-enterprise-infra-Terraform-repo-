terraform {
  backend "s3" {
    bucket         = "eks-enterprise-tf-state-1234567890"
    key            = "prod/eks.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "eks-enterprise-lock"
    encrypt        = true
  }
}

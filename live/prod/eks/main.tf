provider "aws" {
  region = "ap-south-1"
}

data "terraform_remote_state" "networking" {
  backend = "s3"
  config = {
    bucket = "eks-enterprise-tf-state-1234567890"
    key    = "prod/networking.tfstate"
    region = "ap-south-1"
  }
}

module "eks" {
  source = "../../../modules/eks"

  cluster_name    = "prod-eks"
  cluster_version = "1.29"

  vpc_id          = data.terraform_remote_state.networking.outputs.vpc_id
  private_subnets = data.terraform_remote_state.networking.outputs.private_subnets

  tags = {
    Environment = "prod"
    Project     = "eks-enterprise"
  }
}

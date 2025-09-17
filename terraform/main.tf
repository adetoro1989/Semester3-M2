terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = ">= 5.0" }
  }
  required_version = ">= 1.6.0"
}
provider "aws" { region = var.region }
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  name    = "bedrock-vpc"
  cidr    = var.vpc_cidr
  azs     = var.azs
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets
  enable_nat_gateway = true
}
module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  cluster_name    = "bedrock-eks"
  cluster_version = var.k8s_version
  vpc_id          = module.vpc.vpc_id
  subnet_ids      = module.vpc.private_subnets
  eks_managed_node_groups = {
    default = { desired_size = 2, min_size = 1, max_size = 4, instance_types = ["t3.large"] }
  }
  enable_irsa = true
}
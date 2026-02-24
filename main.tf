
module "iam" {
  source = "./modules/iam"
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  azs             = var.azs
}

module "eks" {
  source            = "./modules/eks"
  cluster_name      = var.cluster_name
  subnet_ids        = module.vpc.private_subnets
  cluster_role_arn  = module.iam.cluster_role_arn
  node_role_arn     = module.iam.node_role_arn
}

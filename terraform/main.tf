module "vpc" {
  source                     = "./module/vpc"
  cidr_block                 = var.vpc_cidr_block
  cluster_name               = var.cluster_name
  public_subnet_cidr_blocks  = var.public_subnet_cidr_blocks
  private_subnet_cidr_blocks = var.private_subnet_cidr_blocks
  availability_zones         = var.availability_zones

}

module "eks_cluster" {
  source             = "./module/eks"
  region             = var.region
  cluster_name       = var.cluster_name
  cluster_version    = var.cluster_version
  desired_capacity   = var.desired_capacity
  max_size           = var.max_size
  min_size           = var.min_size
  instance_types     = var.instance_types
  private_subnet_ids = module.vpc.private_subnet_ids
  public_subnet_ids  = module.vpc.public_subnet_ids
}

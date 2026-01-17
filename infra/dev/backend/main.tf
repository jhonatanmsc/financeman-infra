
module "node_group" {
  source        = "../../modules/node_group"
  env           = var.env
  cluster_name  = module.eks.cluster_name
  subnet_ids    = module.vpc.public_subnets
}

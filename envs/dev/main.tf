module "network" {
  source = "../../modules/network"

  name     = var.name
  region   = var.region
  cidr     = var.vpc_cidr
  az_count = var.az_count

  tags = var.tags
}

module "eks" {
  source = "../../modules/eks"

  name               = var.name
  region             = var.region
  kubernetes_version = var.kubernetes_version

  vpc_id          = module.network.vpc_id
  private_subnets = module.network.private_subnet_ids

  node_instance_types = var.node_instance_types
  desired_size        = var.desired_size
  min_size            = var.min_size
  max_size            = var.max_size

  tags = var.tags
}

module "addons" {
  source = "../../modules/addons"
  count  = var.enable_k8s_providers ? 1 : 0

  region       = var.region
  cluster_name = module.eks.cluster_name

  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_issuer_url   = module.eks.oidc_issuer_url

  enable_cloudwatch = var.enable_cloudwatch
  tags              = var.tags

  depends_on = [module.eks]
}
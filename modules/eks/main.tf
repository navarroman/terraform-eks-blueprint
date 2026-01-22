locals {
  cluster_name = var.name
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = local.cluster_name
  cluster_version = var.kubernetes_version

  vpc_id     = var.vpc_id
  subnet_ids = var.private_subnets

  cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = true

  cluster_enabled_log_types = ["api", "audit", "authenticator", "controllerManager", "scheduler"]

  eks_managed_node_groups = {
    default = {
      name           = "${local.cluster_name}-ng"
      instance_types = var.node_instance_types

      desired_size = var.desired_size
      min_size     = var.min_size
      max_size     = var.max_size

      ami_type  = "AL2_x86_64"
      disk_size = 50

      labels = {
        role = "general"
      }

      tags = var.tags
    }
  }

  enable_irsa = true

  tags = var.tags
}
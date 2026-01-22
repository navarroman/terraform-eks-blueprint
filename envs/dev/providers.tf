provider "aws" {
  region = var.region
}

data "aws_eks_cluster" "this" {
  count = var.enable_k8s_providers ? 1 : 0
  name  = module.eks.cluster_name
}

data "aws_eks_cluster_auth" "this" {
  count = var.enable_k8s_providers ? 1 : 0
  name  = module.eks.cluster_name
}

provider "kubernetes" {
  host                   = var.enable_k8s_providers ? data.aws_eks_cluster.this[0].endpoint : null
  cluster_ca_certificate = var.enable_k8s_providers ? base64decode(data.aws_eks_cluster.this[0].certificate_authority[0].data) : null
  token                  = var.enable_k8s_providers ? data.aws_eks_cluster_auth.this[0].token : null
}

provider "helm" {
  kubernetes {
    host                   = var.enable_k8s_providers ? data.aws_eks_cluster.this[0].endpoint : null
    cluster_ca_certificate = var.enable_k8s_providers ? base64decode(data.aws_eks_cluster.this[0].certificate_authority[0].data) : null
    token                  = var.enable_k8s_providers ? data.aws_eks_cluster_auth.this[0].token : null
  }
}
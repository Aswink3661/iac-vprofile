module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.30.2"

  name               = local.cluster_name
  kubernetes_version = "1.37"

  vpc_id                 = module.vpc.vpc_id
  subnet_ids             = module.vpc.private_subnets
  endpoint_public_access = true

  # Give the identity running Terraform cluster-admin access (kubectl/helm).
  # Since module v20 this is no longer granted implicitly.
  enable_cluster_creator_admin_permissions = true

  # Since module v21 EKS no longer bootstraps these networking add-ons by
  # default, so they must be managed explicitly or nodes never become Ready.
  # vpc-cni and kube-proxy are created before the node groups; coredns needs
  # running nodes and kube-proxy (to reach the API server), so it comes last.
  addons = {
    coredns = {}
    kube-proxy = {
      before_compute = true
    }
    vpc-cni = {
      before_compute = true
    }
  }

  eks_managed_node_groups = {
    one = {
      name = "node-group-1"

      # Amazon Linux 2 EKS AMIs are not published for Kubernetes 1.33+
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = ["t3.small"]

      min_size     = 1
      max_size     = 3
      desired_size = 2
    }

    two = {
      name = "node-group-2"

      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = ["t3.small"]

      min_size     = 1
      max_size     = 2
      desired_size = 1
    }
  }
}

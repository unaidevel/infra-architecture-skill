provider "aws" {
  region = "eu-west-1"
}

variable "private_subnet_ids" {
  type        = set(string)
  description = "Private subnets in at least two availability zones."
  validation {
    condition     = length(var.private_subnet_ids) >= 2
    error_message = "Supply at least two subnet IDs."
  }
}

data "aws_iam_role" "cluster" {
  name = "platform-eks-control-plane"
}

data "aws_iam_role" "nodes" {
  name = "platform-eks-nodes"
}

resource "aws_eks_cluster" "platform" {
  name                      = "platform"
  role_arn                  = data.aws_iam_role.cluster.arn
  enabled_cluster_log_types = ["api", "audit", "authenticator"]

  vpc_config {
    subnet_ids              = var.private_subnet_ids
    endpoint_private_access = true
    endpoint_public_access  = false
  }
}

resource "aws_eks_node_group" "apps" {
  cluster_name    = aws_eks_cluster.platform.name
  node_group_name = "apps"
  node_role_arn   = data.aws_iam_role.nodes.arn
  subnet_ids      = var.private_subnet_ids
  instance_types  = ["m6i.large"]

  scaling_config {
    desired_size = 3
    min_size     = 2
    max_size     = 6
  }
}

output "cluster_name" {
  value = aws_eks_cluster.platform.name
}

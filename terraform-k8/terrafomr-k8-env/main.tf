terraform {
  required_version = ">= 1.5.0"
}

# Optional outputs or variables can go here
output "eks_cluster_name" {
  value = aws_eks_cluster.eks_cluster.name
}

output "eks_cluster_endpoint" {
  value = aws_eks_cluster.eks_cluster.endpoint
}

output "eks_node_group_name" {
  value = aws_eks_node_group.example_node_group.node_group_name
}

----
# NOTE:
# This Terraform script creates a minimal EKS cluster with a VPC and public subnets.
# It does not include worker nodes. You need to add an EKS node group
# if you want to run pods in this cluster.
# Make sure your AWS credentials are configured before running `terraform apply`.

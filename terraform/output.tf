#EKS Outputs

output "cluster_name" {
  description = "The name of the EKS cluster."
  value       = module.eks_cluster.cluster_name
}

output "cluster_endpoint" {
  description = "The endpoint for the EKS cluster."
  value       = module.eks_cluster.cluster_endpoint
}

output "eks_cluster_role_arn" {
  description = "The ARN of the IAM role for the EKS cluster."
  value       = module.eks_cluster.eks_cluster_role_arn
}

output "eks_node_group_role_arn" {
  description = "The ARN of the IAM role for the EKS node group."
  value       = module.eks_cluster.eks_node_group_role_arn
}

output "node_group_name" {
  description = "The name of the EKS node group."
  value       = module.eks_cluster.node_group_name
}

#VPC Outputs
output "vpc_id" {
  description = "The ID of the VPC where the EKS cluster is deployed."
  value       = module.vpc.vpc_id
}

output "private_subnet_ids" {
  description = "The IDs of the private subnets."
  value       = module.vpc.private_subnet_ids
}

output "public_subnet_ids" {
  description = "The IDs of the public subnets."
  value       = module.vpc.public_subnet_ids
}

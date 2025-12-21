variable "cluster_name" {
  description = "The name of the EKS cluster"
  type        = string
  default     = "loulah-eks-cluster"
}

variable "cluster_version" {
  description = "The version of the EKS cluster"
  type        = string
  default     = "1.33"
}

variable "region" {
  description = "AWS region"
  type        = string
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs for the EKS cluster"
  type        = list(string)
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for the EKS cluster"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "desired_capacity" {
  description = "Desired capacity for EKS node group"
  type        = number
  default     = 2
}

variable "min_size" {
  description = "Minimum size of EKS node group"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum size of EKS node group"
  type        = number
  default     = 3
}

variable "instance_types" {
  description = "EC2 instance types for EKS node group"
  type        = list(string)
  default     = ["m7i-flex.large"]
}

variable "capacity_type" {
  description = "Node group capacity type"
  type        = string
  default     = "ON_DEMAND"
}
data "aws_eks_cluster" "cluster" {
  name = aws_eks_cluster.eks_cluster.name
}

data "aws_eks_cluster_auth" "cluster" {
  name = aws_eks_cluster.eks_cluster.name
}

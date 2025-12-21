###############
#provider
###############

variable "region" {
  description = "aws region"
  type        = string
  default     = "eu-west-2"
}

###############
#vpc variables
###############

variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"

}

variable "cluster_name" {
  description = "The name of the EKS cluster"
  type        = string
  default     = "loulah-eks-cluster"
}

variable "public_subnet_cidr_blocks" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidr_blocks" {
  description = "List of CIDR blocks for private subnets"
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
}


variable "availability_zones" {
  description = "List of availability zones for the VPC"
  type        = list(string)
  default     = ["eu-west-2a", "eu-west-2b"]

}

###############
#eks variables
###############

variable "cluster_version" {
  description = "The version of the EKS cluster"
  type        = string
  default     = "1.33"
}

variable "desired_capacity" {
  description = "The desired number of worker nodes in the EKS node group"
  type        = number
  default     = 2

}

variable "max_size" {
  description = "The maximum number of worker nodes in the EKS node group"
  type        = number
  default     = 3
}

variable "min_size" {
  description = "The minimum number of worker nodes in the EKS node group"
  type        = number
  default     = 1
}
variable "instance_types" {
  description = "The instance types for the EKS node group"
  type        = list(string)
  default     = ["m7i-flex.large"]
}
variable "capacity_type" {
  description = "The capacity type for the EKS node group (e.g., ON_DEMAND, SPOT)"
  type        = string
  default     = "ON_DEMAND"
}


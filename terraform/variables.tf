
variable "aws_region" {
  description = "AWS region for EKS infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "cluster_name" {
  description = "Existing EKS cluster name"
  type        = string
  default     = "eks-cluster"
}

variable "kubernetes_version" {
  description = "Existing Kubernetes version"
  type        = string
  default     = "1.37"
}

variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
  default     = "vpc-067133619bcf480f9"
}

variable "subnet_ids" {
  description = "Existing EKS subnet IDs"
  type        = list(string)

  default = [
    "subnet-0a72bd2c4d45ccb3d",
    "subnet-04f2022a8e6c79cd9",
    "subnet-04d8c5f3617bae491"
  ]
}

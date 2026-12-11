
output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.existing.name
}

output "eks_cluster_arn" {
  description = "EKS cluster ARN"
  value       = aws_eks_cluster.existing.arn
}

output "eks_cluster_endpoint" {
  description = "EKS Kubernetes API endpoint"
  value       = aws_eks_cluster.existing.endpoint
}

output "eks_cluster_version" {
  description = "Kubernetes version"
  value       = aws_eks_cluster.existing.version
}

output "eks_nodegroup_arn" {
  description = "Managed node group ARN"
  value       = aws_eks_node_group.existing.arn
}

output "vpc_id" {
  description = "Existing VPC ID"
  value       = data.aws_vpc.existing.id
}

output "subnet_ids" {
  description = "Existing subnet IDs"
  value = [
    data.aws_subnet.subnet_1a.id,
    data.aws_subnet.subnet_1b.id,
    data.aws_subnet.subnet_1c.id
  ]
}


# Current AWS identity
data "aws_caller_identity" "current" {}

# Grant IAM user access to EKS
resource "aws_eks_access_entry" "rohit" {
  cluster_name  = aws_eks_cluster.existing.name
  principal_arn = data.aws_caller_identity.current.arn
  type          = "STANDARD"
}

# Grant read-only Kubernetes access
resource "aws_eks_access_policy_association" "rohit_view" {
  cluster_name  = aws_eks_cluster.existing.name
  principal_arn = aws_eks_access_entry.rohit.principal_arn

  policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSViewPolicy"

  access_scope {
    type = "cluster"
  }
}

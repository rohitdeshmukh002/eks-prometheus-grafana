
resource "aws_eks_cluster" "existing" {
  name     = "eks-cluster"
  role_arn = aws_iam_role.eks_cluster_role.arn
  version  = "1.37"

  access_config {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = true
  }

  vpc_config {
    subnet_ids = [
      data.aws_subnet.subnet_1a.id,
      data.aws_subnet.subnet_1b.id,
      data.aws_subnet.subnet_1c.id
    ]

    endpoint_private_access = true
    endpoint_public_access  = true

    public_access_cidrs = [
      "0.0.0.0/0"
    ]
  }

  zonal_shift_config {
    enabled = false
  }
}


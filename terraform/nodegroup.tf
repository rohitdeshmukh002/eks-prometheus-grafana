
resource "aws_eks_node_group" "existing" {
  cluster_name    = aws_eks_cluster.existing.name
  node_group_name = "cluster-ng"

  node_role_arn = aws_iam_role.eks_node_role.arn

  subnet_ids = [
    data.aws_subnet.subnet_1a.id,
    data.aws_subnet.subnet_1b.id,
    data.aws_subnet.subnet_1c.id
  ]

  instance_types = ["c7i-flex.large"]
  ami_type       = "AL2023_x86_64_STANDARD"
  capacity_type  = "ON_DEMAND"
  disk_size      = 20

  scaling_config {
    desired_size = 3
    max_size     = 5
    min_size     = 1
  }

  update_config {
    max_unavailable = 1
    update_strategy = "DEFAULT"
  }

  lifecycle {
    ignore_changes = [
      scaling_config[0].desired_size
    ]
  }

  depends_on = [
    aws_iam_role_policy_attachment.worker_node,
    aws_iam_role_policy_attachment.node_cni,
    aws_iam_role_policy_attachment.ecr_pull
  ]
}


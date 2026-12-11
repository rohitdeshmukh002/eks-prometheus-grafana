resource "aws_eks_addon" "ebs_csi" {
  cluster_name = aws_eks_cluster.existing.name
  addon_name   = "aws-ebs-csi-driver"
}

resource "aws_eks_addon" "coredns" {
  cluster_name = aws_eks_cluster.existing.name
  addon_name   = "coredns"
}

resource "aws_eks_addon" "node_monitoring" {
  cluster_name = aws_eks_cluster.existing.name
  addon_name   = "eks-node-monitoring-agent"
}

resource "aws_eks_addon" "pod_identity" {
  cluster_name = aws_eks_cluster.existing.name
  addon_name   = "eks-pod-identity-agent"
}

resource "aws_eks_addon" "external_dns" {
  cluster_name = aws_eks_cluster.existing.name
  addon_name   = "external-dns"
}

resource "aws_eks_addon" "kube_proxy" {
  cluster_name = aws_eks_cluster.existing.name
  addon_name   = "kube-proxy"
}

resource "aws_eks_addon" "metrics_server" {
  cluster_name = aws_eks_cluster.existing.name
  addon_name   = "metrics-server"
}

resource "aws_eks_addon" "vpc_cni" {
  cluster_name = aws_eks_cluster.existing.name
  addon_name   = "vpc-cni"
}


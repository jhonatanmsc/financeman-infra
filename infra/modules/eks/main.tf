resource "aws_eks_cluster" "this" {
  name     = "eks-${var.env}"
  role_arn = aws_iam_role.eks.arn

  vpc_config {
    subnet_ids = var.subnet_ids
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster
  ]
}

output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = aws_eks_cluster.vprofile_cluster.endpoint
}

output "cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.vprofile_cluster.name
}

output "cluster_arn" {
  description = "EKS cluster ARN"
  value       = aws_eks_cluster.vprofile_cluster.arn
}

output "cluster_version" {
  description = "EKS cluster version"
  value       = aws_eks_cluster.vprofile_cluster.version
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.vprofile_vpc.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = aws_subnet.public_subnets[*].id
}

output "node_group_id" {
  description = "EKS node group ID"
  value       = aws_eks_node_group.vprofile_node_group.id
}

output "node_group_arn" {
  description = "EKS node group ARN"
  value       = aws_eks_node_group.vprofile_node_group.arn
}

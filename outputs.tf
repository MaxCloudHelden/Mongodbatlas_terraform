output "project_id" {
  description = "MongoDB Atlas Project ID"
  value       = mongodbatlas_project.project.id
}

output "cluster_id" {
  description = "MongoDB Cluster ID"
  value       = mongodbatlas_cluster.cluster.cluster_id
}

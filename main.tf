# 01 Projekt erstellen
resource "mongodbatlas_project" "project" {
  name   = var.project_name
  org_id = var.mongodb_atlas_org_id
}

# 02 Cluster erstellen (Free Tier M0)
resource "mongodbatlas_cluster" "cluster" {
  project_id = mongodbatlas_project.project.id
  name       = var.cluster_name

# 03 Provider Settings
  provider_name               = "TENANT"
  backing_provider_name       = "AWS"
  provider_region_name        = "EU_CENTRAL_1"
  provider_instance_size_name = "M0"
}

# 04 Datenbank Benutzer erstellen
resource "mongodbatlas_database_user" "user" {
  username           = var.database_username
  password           = var.database_password
  project_id         = mongodbatlas_project.project.id
  auth_database_name = "admin"

  roles {
    role_name     = "atlasAdmin"
    database_name = "admin"
  }
}

# 05 IP Whitelist für Zugriff von überall (nur zu Testzwecken)
resource "mongodbatlas_project_ip_access_list" "ip" {
  project_id = mongodbatlas_project.project.id
  cidr_block = "0.0.0.0/0"
  comment    = "Allow access from anywhere (development only)"
}

# 05 Datenbank erstellen und mit Example Daten füllen
resource "null_resource" "initialize_database" {
  depends_on = [
    mongodbatlas_cluster.cluster,
    mongodbatlas_database_user.user,
    mongodbatlas_project_ip_access_list.ip
  ]

  provisioner "local-exec" {
    command     = "bash ${path.module}/init_db.sh"
    environment = {
      MONGO_URI = replace(mongodbatlas_cluster.cluster.connection_strings[0].standard_srv, "mongodb+srv://", "mongodb+srv://${var.database_username}:${var.database_password}@")
    }
  }

  triggers = {
    cluster_id = mongodbatlas_cluster.cluster.cluster_id
  }
}

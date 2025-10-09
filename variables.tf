variable "mongodbatlas_public_key" {
  description = "Öffentlicher API-Schlüssel für MongoDB Atlas (wird für die Authentifizierung benötigt)."
  type        = string
  sensitive   = true
}

variable "mongodbatlas_private_key" {
  description = "Privater API-Schlüssel für MongoDB Atlas (wird gemeinsam mit dem öffentlichen Schlüssel verwendet)."
  type        = string
  sensitive   = true
}

variable "project_name" {
  description = "Name des MongoDB Atlas Projekts, in dem der Cluster erstellt wird."
  type        = string
  sensitive   = true
}

variable "cluster_name" {
  description = "Name des MongoDB Atlas Clusters, der bereitgestellt werden soll."
  type        = string
  sensitive   = true
}

variable "mongodb_atlas_org_id" {
  description = "Organisations-ID in MongoDB Atlas, unter der das Projekt angelegt ist."
  type        = string
  sensitive   = true
}

variable "database_username" {
  description = "Benutzername für den Zugriff auf die MongoDB-Datenbank."
  type        = string
  sensitive   = true
}

variable "database_password" {
  description = "Passwort für den MongoDB-Datenbankbenutzer."
  type        = string
  sensitive   = true
}

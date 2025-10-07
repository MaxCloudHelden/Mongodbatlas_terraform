# MongoDB Atlas mit Terraform - Einsteiger Guide

Dieses Projekt zeigt dir, wie du mit **Terraform** automatisch eine MongoDB Atlas Datenbank in der Cloud erstellen kannst. Perfekt für Terraform-Einsteiger!

## Was macht dieses Projekt?

Dieses Terraform-Projekt erstellt automatisch:
- Ein neues MongoDB Atlas Projekt
- Einen kostenlosen MongoDB Cluster (M0 Free Tier)
- Einen Datenbank-Benutzer mit Admin-Rechten
- IP-Zugriffsberechtigung (für Entwicklungszwecke auf alle IPs)
- Eine Datenbank mit 10 Beispiel-Benutzern

## Voraussetzungen

Bevor du startest, brauchst du:

1. **Terraform installiert** (Version 1.0 oder höher)
   - Download: https://www.terraform.io/downloads
   - Überprüfe mit: `terraform version`

2. **MongoDB Atlas Account** (kostenlos)
   - Registriere dich auf: https://www.mongodb.com/cloud/atlas/register

3. **MongoDB Shell (mongosh)** installiert
   - Download: https://www.mongodb.com/try/download/shell
   - Wird für das Initialisieren der Datenbank benötigt

4. **MongoDB Atlas API Keys**
   - Gehe zu: Organisation → Access Manager → API Keys
   - Erstelle einen neuen API Key mit "Organization Project Creator" Berechtigung
   - Speichere Public Key und Private Key!

## Schnellstart

### Schritt 1: Repository klonen
```bash
git clone https://github.com/MaxCloudHelden/Mongodbatlas_terraform.git
cd Mongodbatlas_terraform
```

### Schritt 2: Variablen-Datei erstellen
Erstelle eine Datei namens `terraform.tfvars` mit deinen Zugangsdaten:

```hcl
mongodbatlas_public_key  = "dein-public-key"
mongodbatlas_private_key = "dein-private-key"
mongodb_atlas_org_id     = "deine-organizations-id"
project_name             = "MeinTestProjekt"
cluster_name             = "MeinCluster"
database_username        = "admin"
database_password        = "SicheresPasswort123!"
```

**WICHTIG:** Die Datei `terraform.tfvars` sollte **NICHT** ins Git Repository! Sie enthält sensible Daten.

### Schritt 3: Terraform initialisieren
```bash
terraform init
```
Dieser Befehl lädt alle benötigten Provider herunter (in diesem Fall MongoDB Atlas).

### Schritt 4: Änderungen anzeigen (optional)
```bash
terraform plan
```
Zeigt dir, was Terraform erstellen wird, bevor du es ausführst.

### Schritt 5: Infrastruktur erstellen
```bash
terraform apply
```
- Terraform zeigt dir nochmal alle Änderungen
- Tippe `yes` ein, um zu bestätigen
- Warte ca. 2-3 Minuten, bis alles erstellt ist

### Schritt 6: Fertig!
Deine MongoDB Datenbank ist jetzt online! Du findest sie in deinem MongoDB Atlas Dashboard.

## 📁 Projektstruktur

```
.
├── providers.tf      # Terraform & Provider Konfiguration
├── main.tf          # Hauptkonfiguration (Cluster, DB-User, etc.)
├── variables.tf     # Definition aller Variablen
├── init_db.sh       # Script zum Befüllen der Datenbank
└── terraform.tfvars # Deine Zugangsdaten (nicht im Git!)
```

## Was passiert im Detail?

### 1. Projekt erstellen (`mongodbatlas_project`)
Erstellt ein neues Projekt in deiner MongoDB Atlas Organisation.

### 2. Cluster erstellen (`mongodbatlas_cluster`)
- **Provider:** AWS (über MongoDB Atlas)
- **Region:** EU-Central (Frankfurt)
- **Tier:** M0 (komplett kostenlos!)
- **Typ:** Shared Cluster

### 3. Datenbank-Benutzer (`mongodbatlas_database_user`)
Erstellt einen Admin-User, mit dem du dich zur Datenbank verbinden kannst.

### 4. IP-Whitelist (`mongodbatlas_project_ip_access_list`)
Erlaubt Zugriff von überall (`0.0.0.0/0`).  
**Nur für Entwicklung!** In Produktion solltest du nur bestimmte IPs erlauben.

### 5. Datenbank initialisieren (`null_resource` + Bash-Script)
- Wartet, bis der Cluster bereit ist
- Erstellt eine Datenbank namens "Kunden"
- Erstellt eine Collection "users"
- Fügt 10 Beispiel-Benutzer ein

## Alles wieder löschen

Wenn du die Infrastruktur wieder entfernen möchtest:
```bash
terraform destroy
```
- Tippe `yes` zur Bestätigung
- Alle Ressourcen werden gelöscht

## Wichtige Terraform-Befehle

| Befehl | Beschreibung |
|--------|--------------|
| `terraform init` | Initialisiert das Projekt und lädt Provider |
| `terraform plan` | Zeigt geplante Änderungen an |
| `terraform apply` | Führt Änderungen aus und erstellt Ressourcen |
| `terraform destroy` | Löscht alle erstellten Ressourcen |
| `terraform show` | Zeigt aktuellen Status der Infrastruktur |
| `terraform output` | Zeigt Output-Variablen an |

## Sicherheitshinweise

1. **Niemals API-Keys ins Git committen!**
   - Füge `terraform.tfvars` zu `.gitignore` hinzu
   - Nutze niemals echte Keys in Beispiel-Dateien

2. **IP-Whitelist anpassen für Produktion**
   - `0.0.0.0/0` ist nur für Entwicklung okay
   - In Produktion: Nur spezifische IPs erlauben

3. **Starke Passwörter verwenden**
   - Mindestens 12 Zeichen
   - Groß-/Kleinbuchstaben, Zahlen, Sonderzeichen

## Häufige Probleme

### "Error: error creating MongoDB Atlas Cluster"
- Überprüfe, ob deine API Keys korrekt sind
- Stelle sicher, dass der API Key die richtigen Berechtigungen hat

### "mongosh: command not found"
- Installiere MongoDB Shell: https://www.mongodb.com/try/download/shell

### Script "init_db.sh" funktioniert nicht
- Stelle sicher, dass das Script ausführbar ist: `chmod +x init_db.sh`
- Überprüfe, ob mongosh im PATH ist

## Weiterführende Ressourcen

- [Terraform Dokumentation](https://www.terraform.io/docs)
- [MongoDB Atlas Terraform Provider](https://registry.terraform.io/providers/mongodb/mongodbatlas/latest/docs)
- [MongoDB Atlas Dokumentation](https://docs.atlas.mongodb.com/)



---

**Viel Erfolg beim Lernen von Terraform! 🚀**

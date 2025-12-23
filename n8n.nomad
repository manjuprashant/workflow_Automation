job "n8n" {
  datacenters = ["dc1"]
  type        = "service"

  group "n8n" {
    count = 1

    network {
      port "http" {
        to = 5678
      }
    }

    task "n8n" {
      driver = "docker"

      config {
        image = "n8nio/n8n:latest"
        ports = ["http"]
      }

      template {
        destination = "secrets/env"
        env         = true

        data = <<EOF
# Database configuration (external MariaDB)
DB_TYPE=mysqldb
DB_MYSQLDB_HOST={{ with nomadVar "nomad/jobs/n8n" }}{{ .DB_HOST }}{{ end }}
DB_MYSQLDB_PORT={{ with nomadVar "nomad/jobs/n8n" }}{{ .DB_PORT }}{{ end }}
DB_MYSQLDB_DATABASE={{ with nomadVar "nomad/jobs/n8n" }}{{ .DB_NAME }}{{ end }}
DB_MYSQLDB_USER={{ with nomadVar "nomad/jobs/n8n" }}{{ .DB_USER }}{{ end }}
DB_MYSQLDB_PASSWORD={{ with nomadVar "nomad/jobs/n8n" }}{{ .DB_PASSWORD }}{{ end }}

# n8n encryption key
N8N_ENCRYPTION_KEY={{ with nomadVar "nomad/jobs/n8n" }}{{ .N8N_ENCRYPTION_KEY }}{{ end }}

# Runtime configuration
NODE_ENV=production
N8N_PORT=5678
N8N_PROTOCOL=https
N8N_HOST=n8n.example.com
EOF
      }

      resources {
        cpu    = 500
        memory = 1024
      }

      service {
        name = "n8n"
        port = "http"

        check {
          type     = "http"
          path     = "/healthz"
          interval = "10s"
          timeout  = "2s"
        }
      }
    }
  }
}
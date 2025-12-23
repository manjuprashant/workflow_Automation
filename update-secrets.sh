#!/usr/bin/env bash
set -e

if [ ! -f secrets.env ]; then
  echo "❌ secrets.env file not found"
  echo "Create secrets.env with required variables before running this script"
  exit 1
fi

echo "🔐 Updating Nomad Variables for n8n..."

nomad var put nomad/jobs/n8n @secrets.env

echo "✅ Secrets updated successfully"
echo "ℹ️ Restart the n8n job to apply new secrets"
Expected secrets.env (NOT committed to Git)
env

DB_HOST=mariadb.service.consul
DB_PORT=3306
DB_NAME=n8n
DB_USER=n8n_user
DB_PASSWORD=strong-password
N8N_ENCRYPTION_KEY=long-random-string


Purpose
Safe, repeatable secret updates

Keeps secrets out of shell history

Works across environments
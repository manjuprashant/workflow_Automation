n8n on Nomad with Existing MariaDB
Overview

This project deploys n8n (Workflow Automation) as a secure, stateless, production-ready service on a Nomad cluster, using an existing MariaDB (MySQL-compatible) database for persistence.
All sensitive credentials are managed via Nomad Variables, ensuring zero secrets in code or version control.

Why This Project Exists
 State Persistence

n8n’s default SQLite database is not suitable for production. By using an external MariaDB instance, workflow history, credentials, and executions persist across restarts, crashes, and rescheduling.

Security & Compliance

Hardcoding secrets in Nomad job files is a security risk. This project enforces:

No credentials in .nomad files

Secrets injected dynamically at runtime

Safe storage of job files in Git

Scalability & Reliability

Decoupling compute (n8n) from storage (MariaDB) makes the service stateless, restart-safe, and horizontally scalable.

Architecture
User ──▶ n8n (Nomad + Docker) ──▶ MariaDB (existing)
          │
          └── Secrets injected at runtime via Nomad Variables


Compute: n8n Docker container managed by Nomad

Storage: External MariaDB

Secrets: Nomad Variables (KV)

Networking: Private DB access, public HTTP/HTTPS for UI

Repository Structure
n8n-nomad-mariadb/
├── README.md
├── nomad/
│   ├── n8n.nomad
│   └── variables.example.hcl
├── docs/
│   ├── architecture.md
│   ├── security.md
│   ├── deployment.md
│   ├── validation.md
│   └── operations.md
├── scripts/
│   ├── deploy.sh
│   ├── update-secrets.sh
│   └── verify-persistence.sh
└── diagrams/
    └── architecture.png

Prerequisites

Nomad ≥ 1.5

Docker driver enabled on Nomad clients

Existing MariaDB instance reachable from Nomad

Nomad Variables enabled

(Optional) Consul & Traefik for service discovery and ingress

MariaDB Requirements

The following must exist on the MariaDB server:

CREATE DATABASE n8n;
CREATE USER 'n8n_user'@'%' IDENTIFIED BY 'strong-password';
GRANT ALL PRIVILEGES ON n8n.* TO 'n8n_user'@'%';
FLUSH PRIVILEGES;

Secrets Management (Nomad Variables)

Secrets are stored securely using Nomad Variables:

nomad var put nomad/jobs/n8n \
  DB_HOST=mariadb.service.consul \
  DB_PORT=3306 \
  DB_NAME=n8n \
  DB_USER=n8n_user \
  DB_PASSWORD=strong-password \
  N8N_ENCRYPTION_KEY=long-random-random-string


✔ Secrets are never committed to Git
✔ Injected only at allocation runtime

Deployment

Deploy n8n using the provided Nomad job file:

nomad job run nomad/n8n.nomad


Check status:

nomad job status n8n

Health Verification

n8n should show Healthy in the Nomad UI

HTTP health check should pass

Logs should confirm MySQL/MariaDB connection

nomad alloc logs <alloc-id>

Persistence Validation

Create a workflow in n8n

Restart the job:

nomad job stop n8n
nomad job run nomad/n8n.nomad


Verify the workflow still exists

✔ Confirms MariaDB persistence
✔ Confirms stateless deployment

Security Guarantees

No credentials in n8n.nomad

No secrets in Git

Secrets only accessible via Nomad ACLs

Encryption key managed securely

See docs/security.md for details.

Acceptance Criteria

 n8n service shows Healthy in Nomad UI

 Successfully connects to external MariaDB

 No secrets visible in job files

 No data loss after restart

Operations

Secrets can be rotated via nomad var put

Service can be restarted or rescheduled safely

Database remains the single source of truth

See docs/operations.md for runbooks.

Optional Enhancements

Traefik ingress with HTTPS

MariaDB backups and restore automation

High-availability n8n deployment

Prometheus monitoring

Summary

This repository delivers a secure, production-grade n8n deployment that is:

Stateless

Persistent

Restart-safe

Scalable

Audit-friendly

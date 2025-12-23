# Deployment Guide

## Prerequisites
- Nomad cluster with Docker driver
- Existing MariaDB database
- Nomad Variables enabled
- Network connectivity to DB

## Step 1: Configure MariaDB
Ensure database and user exist with correct permissions.

## Step 2: Store Secrets
```bash
nomad var put nomad/jobs/n8n \
  DB_HOST=... \
  DB_PORT=3306 \
  DB_NAME=n8n \
  DB_USER=n8n_user \
  DB_PASSWORD=...
Step 3: Deploy n8n
bash
Copy code
nomad job run nomad/n8n.nomad
Step 4: Verify Deployment
bash
Copy code
nomad job status n8n
Rollback
bash
Copy code
nomad job stop n8n
Redeploy previous version if required.

Updating Secrets
Secrets can be updated independently:

bash
Copy code
nomad var put nomad/jobs/n8n
Restart allocation to apply changes.

yaml
Copy code

---

## 📄 `docs/validation.md`

```md
# Validation & Testing

## Acceptance Criteria
- Service is healthy in Nomad UI
- n8n connects to MariaDB
- No secrets in job file
- Data persists across restarts

## Health Validation
- Nomad service check passes
- HTTP endpoint reachable

## Database Validation
- Tables created in MariaDB
- Logs confirm MySQL driver usage

## Persistence Test
1. Create workflow in n8n
2. Restart Nomad task
3. Workflow still exists

## Security Validation
- Review `n8n.nomad` for secrets (none present)
- Confirm secrets only exist in Nomad Variables

## Failure Simulation
- Kill container → auto-recovery
- Restart node → rescheduling works
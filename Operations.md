# Operations & Runbook

## Routine Operations

### Restart Service
```bash
nomad job stop n8n
nomad job run nomad/n8n.nomad
Scale Service
Increase group count (requires DB readiness).

Secret Rotation
Update Nomad Variables

Restart allocation

Verify connectivity

Monitoring
Nomad UI for health

Logs via nomad alloc logs

Optional Prometheus metrics

Backup Strategy
Database-level backups (MariaDB)

n8n has no local state to back up

Known Failure Modes
DB unavailable → n8n fails to start

Network partition → degraded service

Recovery
Restore DB from backup if needed

Redeploy n8n job safely

Ownership
Infra team owns Nomad job

DB team owns MariaDB availability
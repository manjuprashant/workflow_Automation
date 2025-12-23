#!/usr/bin/env bash
set -e

echo "🚀 Deploying n8n Nomad job..."

nomad job run nomad/n8n.nomad

echo "✅ Deployment triggered successfully"



Purpose
One-command deployment

Used by engineers or CI pipelines

Fails fast on errors


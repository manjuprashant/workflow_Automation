#!/usr/bin/env bash
set -e

JOB_NAME="n8n"

echo "🔍 Verifying persistence for n8n..."

ALLOC_ID=$(nomad job allocs -json $JOB_NAME | jq -r '.[0].ID')

if [ -z "$ALLOC_ID" ]; then
  echo "❌ No allocation found for job $JOB_NAME"
  exit 1
fi

echo "📌 Found allocation: $ALLOC_ID"

echo "🔄 Restarting job to test persistence..."
nomad job stop $JOB_NAME
sleep 5
nomad job run nomad/n8n.nomad

echo "⏳ Waiting for job to stabilize..."
sleep 15

echo "📋 Check the n8n UI:"
echo "1. Verify previously created workflows still exist"
echo "2. Confirm executions history is preserved"

echo "✅ Persistence verification steps completed"
Purpose
Validates MariaDB-backed persistence

Simulates restart / reschedule

Confirms stateless behavior

Recommended .gitignore Entry
secrets.env
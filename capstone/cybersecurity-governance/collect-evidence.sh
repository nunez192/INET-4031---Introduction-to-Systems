#!/bin/bash

cd "$(git rev-parse --show-toplevel)" || exit 1

BASE=capstone/cybersecurity-governance
OUT="$BASE/evidence/$(date +%Y-%m-%d-%H%M%S)"
mkdir -p "$OUT"

START=$(date +%s)

run_check() {
    name="$1"
    shift
    echo "Running $name..."
    "$@" > "$OUT/$name.txt" 2>&1
    rc=$?
    echo "$name: exit code $rc" >> "$OUT/summary.txt"
}

echo "Security Evidence Collection"
date > "$OUT/summary.txt"

IMAGE=$(kubectl get deployment web \
    -o jsonpath='{.spec.template.spec.containers[0].image}')

run_check environment kubectl get nodes
run_check pods kubectl get pods
run_check networkpolicy kubectl describe networkpolicy db-clients

run_check trivy timeout 90 trivy image \
    --severity HIGH,CRITICAL "$IMAGE"

run_check gitleaks timeout 45 gitleaks git \
    --redact --report-format json \
    --report-path "$OUT/gitleaks.json" .

CHECKOV="$HOME/cybersecurity-governance-venv/bin/checkov"

if [ ! -x "$CHECKOV" ]; then
    CHECKOV="$HOME/checkov-venv/bin/checkov"
fi

run_check checkov timeout 90 "$CHECKOV" \
    -d week-5 --framework terraform

echo "Running kube-score..."
kubectl get deployment web db -o yaml |
    timeout 30 kube-score score - \
    > "$OUT/kube-score.txt" 2>&1

echo "kube-score exit code: $?" >> "$OUT/summary.txt"

END=$(date +%s)
echo "Runtime: $((END-START)) seconds" >> "$OUT/summary.txt"

echo "Evidence saved to: $OUT"
cat "$OUT/summary.txt"

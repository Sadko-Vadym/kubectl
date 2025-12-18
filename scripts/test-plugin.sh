#!/bin/bash

# Test script for kubectl-kubeplugin
# This script demonstrates how the plugin works without requiring a real cluster

echo "=== Testing kubectl-kubeplugin ==="
echo ""

# Test 1: Show usage
echo "Test 1: Showing usage (no arguments)"
echo "Command: bash kubectl-kubeplugin"
bash kubectl-kubeplugin
echo ""

# Test 2: Show usage (one argument only)
echo "Test 2: Showing usage (missing namespace argument)"
echo "Command: bash kubectl-kubeplugin pod"
bash kubectl-kubeplugin pod
echo ""

# Test 3: Simulate successful execution
echo "Test 3: Simulating successful execution"
echo "Command: bash kubectl-kubeplugin pod kube-system"
echo ""
echo "Expected output format:"
echo "Resource, Namespace, Name, CPU, Memory"
echo "pod, kube-system, coredns-5d78c9869d-8xqzk, 3m, 15Mi"
echo "pod, kube-system, etcd-minikube, 25m, 89Mi"
echo "..."
echo ""
echo "Note: Actual execution requires:"
echo "  - kubectl installed and configured"
echo "  - Access to a Kubernetes cluster"
echo "  - Metrics Server running in the cluster"
echo ""

echo "=== Test completed ==="


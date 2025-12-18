# kubectl-kubeplugin

A kubectl plugin to retrieve resource usage statistics from Kubernetes clusters.

## Description

This plugin extends kubectl functionality to easily retrieve CPU and memory usage statistics for Kubernetes resources in a formatted output.

## Prerequisites

- `kubectl` installed and configured
- Access to a Kubernetes cluster
- Metrics Server installed in the cluster (required for `kubectl top` command)

### Installing Metrics Server

If Metrics Server is not installed in your cluster, you can install it with:

```bash
kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml
```

## Installation

### Option 1: Manual Installation

1. Download the plugin script:
```bash
curl -LO https://raw.githubusercontent.com/Sadko-Vadym/kubectl/main/scripts/kubectl-kubeplugin
```

2. Make it executable:
```bash
chmod +x kubectl-kubeplugin
```

3. Move it to a directory in your PATH:
```bash
# Linux/macOS
sudo mv kubectl-kubeplugin /usr/local/bin/

# Windows (PowerShell - run as Administrator)
Move-Item kubectl-kubeplugin C:\Windows\System32\kubectl-kubeplugin
```

### Option 2: Local Development/Testing

1. Clone the repository:
```bash
git clone https://github.com/Sadko-Vadym/kubectl.git
cd kubectl
```

2. Make the script executable:
```bash
chmod +x scripts/kubectl-kubeplugin
```

3. Add the scripts directory to your PATH or create a symlink:
```bash
# Linux/macOS - Add to PATH
export PATH=$PATH:$(pwd)/scripts

# Or create a symlink
sudo ln -s $(pwd)/scripts/kubectl-kubeplugin /usr/local/bin/kubectl-kubeplugin
```

For Windows (PowerShell):
```powershell
# Add to PATH for current session
$env:PATH += ";$(Get-Location)\scripts"

# Or copy to a directory in PATH
Copy-Item scripts\kubectl-kubeplugin C:\Windows\System32\
```

## Usage

### Basic Syntax

```bash
kubectl kubeplugin <resource-type> <namespace>
```

### Arguments

- `resource-type` - Type of Kubernetes resource (e.g., pod, deployment, node)
- `namespace` - Namespace to query (use 'all' for all namespaces)

### Examples

Get pod statistics from kube-system namespace:
```bash
kubectl kubeplugin pod kube-system
```

Get deployment statistics from default namespace:
```bash
kubectl kubeplugin deployment default
```

Get pod statistics from all namespaces:
```bash
kubectl kubeplugin pod all
```

Get node statistics (nodes are cluster-wide):
```bash
kubectl kubeplugin node kube-system
```

### Output Format

The plugin outputs statistics in CSV format:
```
Resource, Namespace, Name, CPU, Memory
```

Example output:
```
Resource, Namespace, Name, CPU, Memory
pod, kube-system, coredns-5d78c9869d-abcde, 3m, 15Mi
pod, kube-system, etcd-minikube, 25m, 89Mi
pod, kube-system, kube-apiserver-minikube, 45m, 256Mi
```

## Testing

To test the plugin with a real cluster:

1. Ensure you have access to a Kubernetes cluster:
```bash
kubectl cluster-info
```

2. Verify Metrics Server is running:
```bash
kubectl get deployment metrics-server -n kube-system
```

3. Test the plugin:
```bash
kubectl kubeplugin pod kube-system
```

## Troubleshooting

### Error: "Metrics API not available"

This means Metrics Server is not installed. Install it using the command in the Prerequisites section.

### Error: "error: unknown command"

Make sure:
1. The script is named `kubectl-kubeplugin` (with the `kubectl-` prefix)
2. The script is executable (`chmod +x kubectl-kubeplugin`)
3. The script is in a directory listed in your PATH

### Error: "Failed to retrieve resource statistics"

Check:
1. kubectl is properly configured (`kubectl config view`)
2. You have access to the cluster (`kubectl get nodes`)
3. The namespace exists (`kubectl get namespaces`)
4. Metrics Server is running

## How It Works

The plugin uses the `kubectl top` command to retrieve resource usage statistics and formats the output in a readable CSV format. It supports:

- Single namespace queries
- All namespaces queries
- Multiple resource types (pods, deployments, nodes, etc.)
- Error handling and validation

## Contributing

Feel free to submit issues and enhancement requests!

## License

MIT License

## Author

Sadko-Vadym

## Repository

https://github.com/Sadko-Vadym/kubectl


# Notes

All k8s resources will be created in namespace: `practice`

> In all manifest files, refer the namespace using `.Release.Namespace`

```bash
# Install a chart
helm install practice-release ./practice -n practice --create-namespace

# list charts
helm list -A

# Uninstall the release
helm uninstall practice-release -n practice && kubectl delete namespace practice

# Test the rendering, not installation
helm install --debug --dry-run goodly-guppy ./practice > ./practice/debug.yaml

# Get all the manifests created using this chart
helm get manifest practice-release -n practice

# You need to create the token while login to dashboard, dashboard-admin-user is the ServiceAccount
kubectl -n practice create token dashboard-admin-user
```

- values.yaml is automatically passed. or pass with -f flag in `helm install -f val.yaml`, or set using `--set foo=bar`

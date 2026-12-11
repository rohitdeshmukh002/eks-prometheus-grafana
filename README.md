# EKS Prometheus Grafana

Terraform configuration for AWS/EKS and Kubernetes manifests for workloads running on the cluster.

## Repository layout

- `terraform/` — AWS networking references, EKS, IAM, add-ons, and Cluster Autoscaler.
- `kubernetes/nginx/` — Nginx Helm chart and its Argo CD `Application` manifest.
- `kubernetes/monitoring/prometheus/` — reserved for Prometheus configuration (not configured yet).
- `kubernetes/monitoring/grafana/` — reserved for Grafana configuration (not configured yet).

## Prerequisites

- Terraform installed.
- AWS CLI configured with credentials for the account containing the EKS infrastructure.
- `kubectl` for accessing the cluster.
- Helm for installing the Nginx chart directly, or Argo CD installed in the cluster to use the Argo CD manifest.

Check that AWS credentials are available before running Terraform:

```sh
aws sts get-caller-identity
```

For a named AWS CLI profile, set it for the current shell first:

```sh
export AWS_PROFILE=your-profile
aws sts get-caller-identity
```

## Terraform workflow

Run Terraform commands from the repository root with `-chdir=terraform`.

1. Initialize the working directory:

   ```sh
   terraform -chdir=terraform init
   ```

2. Check formatting and configuration:

   ```sh
   terraform -chdir=terraform fmt -check -recursive
   terraform -chdir=terraform validate
   ```

3. Inspect the state and proposed changes:

   ```sh
   terraform -chdir=terraform state list
   terraform -chdir=terraform plan
   ```

4. Apply only after confirming the plan is expected:

   ```sh
   terraform -chdir=terraform apply
   ```

5. View Terraform outputs:

   ```sh
   terraform -chdir=terraform output
   ```

The local backend stores state at `terraform.tfstate` in the repository root. Do not move or delete this file when running Terraform from `terraform/`.

**State warning:** the state reported zero tracked resources during the last check, while the configuration declares EKS and related AWS resources. If those resources already exist in AWS, do not apply until the Terraform state and plan have been reconciled with the live infrastructure. A successful `init` or `validate` does not confirm that applying is safe.

Terraform reads local overrides from `terraform/terraform.tfvars`. That file is ignored by Git; keep it private and do not commit credentials or secrets.

## Connect to EKS

After confirming the cluster exists and AWS credentials point to the correct account, configure `kubectl`:

```sh
aws eks update-kubeconfig --region ap-south-1 --name eks-cluster
kubectl get nodes
```

## Deploy Nginx

Choose **one** deployment method.

### Install the chart directly with Helm

From the repository root, install or upgrade Nginx in the `nginx-demo` namespace:

```sh
helm upgrade --install nginx kubernetes/nginx \
  --namespace nginx-demo \
  --create-namespace
```

Check the deployment:

```sh
kubectl -n nginx-demo get deployments,services,pods
```

### Deploy through Argo CD

The manifest at `kubernetes/nginx/nginx-app.yaml` creates an Argo CD application. Confirm its `repoURL` and `targetRevision` refer to the Git repository and branch containing this chart, then apply it:

```sh
kubectl apply -f kubernetes/nginx/nginx-app.yaml
kubectl -n argocd get applications nginx-demo
```

Argo CD is configured to create the `nginx-demo` namespace and synchronize the chart automatically.

## Monitoring

Prometheus and Grafana directories are placeholders only; no charts, manifests, or installation commands are configured yet.

## Cleanup

`terraform destroy` removes resources tracked in the configured Terraform state. Only run it when you intend to delete those resources and have reviewed the plan:

```sh
terraform -chdir=terraform destroy
```

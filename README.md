# Azure VM Lab — Terraform + GitHub Actions

Deploys a Linux Ubuntu 20.04 virtual machine on Azure with Nginx, a Virtual Network, and all required networking resources. Infrastructure is managed entirely with Terraform and automated via GitHub Actions.

---

## Architecture

```
Azure Subscription
└── rg-lab-azure-vm-andresortiz  (West Europe)
    ├── vnet-azure-vm-lab-lab          (10.0.0.0/16)
    │   └── snet-azure-vm-lab-lab      (10.0.1.0/24)
    │       └── nsg-azure-vm-lab-lab   (allow HTTP/HTTPS/SSH inbound)
    ├── pip-vm-lab-andresortiz         (Standard, Static, Zone 3)
    ├── nic-vm-lab-andresortiz
    └── vm-lab-andresortiz             (Standard_D2s_v3, Zone 3, Ubuntu 20.04 Focal)
        └── Nginx (via cloud-init)
```

### Azure ↔ AWS Equivalences

| Component       | Azure                          | AWS                        |
|-----------------|--------------------------------|----------------------------|
| Virtual Machine | Azure Virtual Machine          | EC2 Instance               |
| OS Disk         | Azure Managed Disk             | EBS Volume                 |
| Public IP       | Azure Public IP (Standard SKU) | Elastic IP (EIP)           |
| Virtual Network | Azure Virtual Network (VNet)   | VPC                        |
| Subnet          | Azure Subnet                   | VPC Subnet                 |
| NSG             | Network Security Group (NSG)   | Security Group             |

---

## Project Structure

```
azure-vm-lab/
├── .github/
│   └── workflows/
│       ├── deploy.yml          # CI/CD: fmt → validate → plan → apply
│       └── destroy.yml         # Manual teardown with confirmation gate
├── modules/
│   ├── networking/
│   │   ├── main.tf             # VNet, Subnet, NSG, NSG Association
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── virtual-machine/
│       ├── main.tf             # Public IP, NIC, Linux VM
│       ├── variables.tf
│       ├── outputs.tf
│       └── cloud-init.yaml     # Nginx installation script
├── main.tf                     # Resource Group + module calls
├── variables.tf                # All root variable declarations
├── outputs.tf                  # Public IP, SSH command, Nginx URL
├── providers.tf                # azurerm provider + version constraints
├── terraform.tfvars            # Non-sensitive variable values
├── .gitignore
└── README.md
```

---

## Prerequisites

| Requirement         | Version / Notes                                      |
|---------------------|------------------------------------------------------|
| Terraform CLI       | >= 1.5.0                                             |
| Azure CLI           | For local authentication (`az login`)                |
| Azure Subscription  | Free trial confirmed working with parameters below   |
| GitHub repository   | With Actions enabled and Environments configured     |

---

## Key Configuration

The following values are pre-configured in `terraform.tfvars` and confirmed compatible with an Azure free-trial account:

| Parameter        | Value                            | Reason                                      |
|------------------|----------------------------------|---------------------------------------------|
| `location`       | `westeurope`                     | Free-tier quota available                   |
| `vm_size`        | `Standard_D2s_v3`                | Available in zone 3, within quota           |
| `image_offer`    | `0001-com-ubuntu-server-focal`   | Ubuntu 20.04 LTS Focal Fossa                |
| `image_sku`      | `20_04-lts-gen2`                 | Gen2 image, confirmed available             |
| `zone`           | `3`                              | Tested and available in westeurope          |

---

## GitHub Actions Secrets Configuration

Go to **Settings → Secrets and variables → Actions → New repository secret** and add:

| Secret Name              | Description                                    |
|--------------------------|------------------------------------------------|
| `ARM_CLIENT_ID`          | Azure Service Principal App (Client) ID        |
| `ARM_CLIENT_SECRET`      | Azure Service Principal secret                 |
| `ARM_SUBSCRIPTION_ID`    | Azure Subscription ID                          |
| `ARM_TENANT_ID`          | Azure Active Directory Tenant ID               |
| `TF_VAR_ADMIN_PASSWORD`  | VM administrator password (min 12 chars, mixed)|

### Create Service Principal

```bash
az ad sp create-for-rbac \
  --name "sp-terraform-lab" \
  --role "Contributor" \
  --scopes "/subscriptions/<SUBSCRIPTION_ID>" \
  --output json
```

The output provides `appId` (CLIENT_ID), `password` (CLIENT_SECRET), and `tenant` (TENANT_ID).

---

## Local Execution

### 1. Authenticate with Azure

```bash
az login
az account set --subscription "<SUBSCRIPTION_ID>"
```

### 2. Set the VM password

Create a `secret.auto.tfvars` file (gitignored):

```hcl
admin_password = "YourSecureP@ssword123!"
```

Password requirements: 12+ characters, uppercase, lowercase, digit, special character.

### 3. Initialize and Deploy

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

### 4. Retrieve Outputs

```bash
terraform output
# nginx_url      = "http://<PUBLIC_IP>"
# ssh_command    = "ssh azureuser@<PUBLIC_IP>"
```

### 5. Destroy

```bash
terraform destroy
```

---

## GitHub Actions Execution

### Deploy Workflow (`deploy.yml`)

**Trigger:** Push to `main` branch (on `.tf` or `.tfvars` file changes), or manual dispatch.

**Pipeline stages:**

```
Format & Validate → Plan → Apply
```

1. `terraform fmt -check` — fails if files are not formatted
2. `terraform validate` — syntax and logic check
3. `terraform plan -out=tfplan` — saved plan uploaded as artifact
4. `terraform apply tfplan` — applies the saved plan (requires `production` environment approval if configured)

### Destroy Workflow (`destroy.yml`)

**Trigger:** Manual (`workflow_dispatch`) only.

**Confirmation gate:** You must type `DESTROY` in the input field to proceed.

**Pipeline stages:**

```
Confirm → Plan Destroy → Apply Destroy
```

---

## Deployment Verification (Evidence)

After a successful deploy, collect the following as lab evidence:

1. **Terraform output** — copy the `nginx_url` and `public_ip_address` values from the Actions log.
2. **Browser access** — open `http://<PUBLIC_IP>` and capture a screenshot of the Nginx welcome page.
3. **Azure Portal** — screenshot of the Resource Group `rg-lab-azure-vm-andresortiz` showing all created resources.
4. **GitHub Actions** — screenshot of the completed `Terraform Deploy` workflow run (green checkmarks).

---

## Troubleshooting

| Error                                                    | Cause & Fix                                                                                          |
|----------------------------------------------------------|------------------------------------------------------------------------------------------------------|
| `QuotaExceeded` on VM create                             | Free-trial vCPU quota exhausted. `Standard_D2s_v3` uses 2 vCPUs. Delete other running VMs first.   |
| `ZonalAllocationFailed`                                  | Zone 3 unavailable for this SKU. This config is pre-validated for zone 3 + `Standard_D2s_v3`.       |
| Public IP address is `null` after apply                  | Static IPs are allocated after NIC association. Run `terraform refresh` or wait 30 seconds.          |
| Browser shows connection refused on port 80              | cloud-init may still be running. Wait 2–3 minutes after VM creation for Nginx to install.           |
| `InvalidTemplateDeployment` on image reference           | Ensure `image_offer = "0001-com-ubuntu-server-focal"` and `image_sku = "20_04-lts-gen2"` are exact. |
| `AuthorizationFailed` in GitHub Actions                  | Service Principal lacks Contributor role on the subscription. Re-run `az ad sp create-for-rbac`.    |
| `terraform fmt -check` fails in CI                       | Run `terraform fmt -recursive` locally before pushing.                                               |

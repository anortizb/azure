# ---------------------------------------------------------------------------
# Global
# ---------------------------------------------------------------------------
resource_group_name = "rg-lab-azure-vm-andresortiz"
location            = "westeurope"
project             = "azure-vm-lab"
environment         = "lab"

# ---------------------------------------------------------------------------
# Networking
# ---------------------------------------------------------------------------
vnet_address_space    = ["10.0.0.0/16"]
subnet_address_prefix = "10.0.1.0/24"

# ---------------------------------------------------------------------------
# Virtual Machine
# ---------------------------------------------------------------------------
vm_name        = "vm-lab-andresortiz"
vm_size        = "Standard_D2s_v3"
admin_username = "azureuser"
# admin_password is intentionally omitted here.
# Set it via:
#   - GitHub Actions secret: TF_VAR_admin_password
#   - Local override file:   secret.auto.tfvars  (gitignored)
zone = "3"

# ---------------------------------------------------------------------------
# OS Image — Ubuntu 20.04 LTS (Focal Fossa) — confirmed available in
# westeurope / zone 3 under free-trial quota
# ---------------------------------------------------------------------------
image_publisher = "Canonical"
image_offer     = "0001-com-ubuntu-server-focal"
image_sku       = "20_04-lts-gen2"
image_version   = "latest"

# ---------------------------------------------------------------------------
# OS Disk
# ---------------------------------------------------------------------------
os_disk_size_gb = 30
os_disk_type    = "Standard_LRS"

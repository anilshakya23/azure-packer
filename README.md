# Azure Packer Image Build

This repository contains **Packer templates** used to build **custom Azure VM images** (Managed Images or Shared Image Gallery) with pre-installed software and configurations.

The images produced here are typically consumed by **Terraform** or **Azure DevOps pipelines** to provision infrastructure consistently across environments.

---

## 🧱 What This Project Does

- Builds Azure VM images using **Packer**
- Installs and configures OS-level dependencies
- Produces **golden images** for reuse
- Ensures consistent, repeatable VM builds

---

## 📁 Repository Structure

```text
azure-packer/
├── images/
│   ├── linux/
│   │   ├── ubuntu.pkr.hcl
│   │   └── variables.pkr.hcl
│   └── windows/
│       ├── windows-server.pkr.hcl
│       └── variables.pkr.hcl
│
├── scripts/
│   ├── install_docker.sh
│   ├── install_nginx.sh
│   ├── windows_setup.ps1
│   └── hardening.sh
│
├── variables.pkr.hcl
├── locals.pkr.hcl
└── README.md


🔧 Prerequisites

Ensure the following tools are installed:

Packer
 (v1.9+ recommended)

Azure CLI

An active Azure subscription

Proper Azure permissions to create:

Resource Groups

Managed Images or Shared Image Gallery

Login to Azure:

az login


Set the subscription:

az account set --subscription "<SUBSCRIPTION_ID>"

🔐 Authentication

This project uses Azure CLI authentication by default.

Alternatively, Service Principal authentication can be used in CI/CD:

export ARM_CLIENT_ID=""
export ARM_CLIENT_SECRET=""
export ARM_SUBSCRIPTION_ID=""
export ARM_TENANT_ID=""

🧩 Packer Configuration
Example Builder (Azure ARM)
source "azure-arm" "ubuntu" {
  os_type         = "Linux"
  image_publisher = "Canonical"
  image_offer     = "0001-com-ubuntu-server-jammy"
  image_sku       = "22_04-lts"

  managed_image_name                = "ubuntu-22-04-custom"
  managed_image_resource_group_name = "packer-images-rg"
  location                          = "East US"

  vm_size = "Standard_DS2_v2"
}

🚀 Build an Image
Validate Template
packer init .
packer validate .

Build Image
packer build .


For a specific template:

packer build images/linux/ubuntu.pkr.hcl

📦 Output Artifacts

Depending on configuration, Packer will produce:

Azure Managed Images

or Shared Image Gallery versions

These images can then be referenced in Terraform:

source_image_id = "/subscriptions/xxx/resourceGroups/packer-images-rg/providers/Microsoft.Compute/images/ubuntu-22-04-custom"

🛡 Best Practices

Use Shared Image Gallery for production

Keep images minimal (no app secrets baked in)

Version images clearly

Automate builds via CI/CD

Regularly patch and rebuild images

🔄 CI/CD Integration

This project is designed to run inside:

Azure DevOps Pipelines

GitHub Actions

Typical pipeline steps:

Authenticate to Azure

packer init

packer validate

packer build

📌 Future Enhancements

CIS hardening

Image versioning automation

Image cleanup jobs

Multi-region replication

Vulnerability scanning

👤 Author

Maintained by the DevOps / Cloud Infrastructure team.

📄 License

Internal use only. Add an open-source license if required.
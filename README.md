🚀 Azure Custom Image Creation using Packer

This project demonstrates how to create a custom Azure Managed Image using HashiCorp Packer (HCL2) with a clean, variable-driven approach.

The setup avoids hard-coded values in the Packer template and supports reusable, production-ready configuration.

📌 What This Project Does

Builds a custom Ubuntu 22.04 image on Azure

Uses Azure ARM builder

Stores the image as a Managed Image

Uses Packer variables for flexibility

No environment variables required (values provided via .pkrvars.hcl)

🧱 Project Structure
.
├── ubuntu.pkr.hcl              # Main Packer template
├── variables.pkr.hcl           # Variable declarations
├── packer.auto.pkrvars.hcl     # Variable values
└── README.md

🔧 Prerequisites

Make sure you have the following installed and configured:

Packer v1.9+ (tested with v1.14.x)

Azure CLI

An existing Azure Resource Group

Azure Service Principal credentials

🔐 Azure Authentication

This project uses Service Principal authentication.

Values are provided via packer.auto.pkrvars.hcl (no ENV vars).

Required:

subscription_id

tenant_id

client_id

client_secret
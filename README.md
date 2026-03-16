# aws-iac-terraform-3tier
aws-iac-terraform-3tier


AWS Infrastructure as Code project using Terraform to deploy a 3-tier architecture.

---

# Terraform Backend Setup (S3 + DynamoDB)

Before running Terraform, create an **S3 bucket for storing the Terraform state** and a **DynamoDB table for state locking**.

## 1. Create S3 Bucket for Terraform State

```bash
aws s3api create-bucket \
--bucket terraform-3tire-project-bucket \
--region eu-north-1 \
--create-bucket-configuration LocationConstraint=eu-north-1
```

## 2. Enable Versioning on the S3 Bucket

Versioning helps protect the Terraform state file from accidental deletion or overwrites.

```bash
aws s3api put-bucket-versioning \
--bucket terraform-3tire-project-bucket \
--versioning-configuration Status=Enabled
```

## 3. Create DynamoDB Table for Terraform State Locking

This table prevents multiple Terraform executions from modifying the state simultaneously.

```bash
aws dynamodb create-table \
--table-name terraform-lock-table \
--attribute-definitions AttributeName=LockID,AttributeType=S \
--key-schema AttributeName=LockID,KeyType=HASH \
--billing-mode PAY_PER_REQUEST \
--region eu-north-1
```

## 4. Verify Resources

Check if the bucket was created:

```bash
aws s3 ls
```

Check if the DynamoDB table exists:

```bash
aws dynamodb list-tables --region eu-north-1
```

---

# Initialize Terraform

```bash
terraform init
```

This will configure Terraform to store its state file in **S3** and use **DynamoDB for state locking**.

---

# Terraform Workspaces (Dev & Prod)

Terraform workspaces allow you to manage **multiple environments using the same code**.

## List Existing Workspaces

```bash
terraform workspace list
```

Default workspace:

```
* default
```

---

## Create Dev Workspace

```bash
terraform workspace new dev
```

---

## Create Prod Workspace

```bash
terraform workspace new prod
```

---

## Switch Workspace

Switch to **dev**:

```bash
terraform workspace select dev
```

Switch to **prod**:

```bash
terraform workspace select prod
```

---

## Verify Current Workspace

```bash
terraform workspace show
```

---

## Deploy Infrastructure

After selecting the workspace:

```bash
terraform plan
terraform apply
```

Each workspace will maintain **separate Terraform state**, allowing independent infrastructure for:

* **dev environment**
* **prod environment**

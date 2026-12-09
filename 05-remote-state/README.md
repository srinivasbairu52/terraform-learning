# 05 — Terraform remote state: S3 + KMS + locking

This documents the production-style remote-state design we studied.

## Design from the learning session

- S3 bucket: `srinivas-terraform-state-2026`
- State key: `terraform/dev/terraform.tfstate`
- Region: `us-east-1`
- KMS key alias: `alias/terraform-state`
- Encryption: SSE-KMS
- Versioning: enabled
- Public access: fully blocked
- Locking: native S3 lockfile (`use_lockfile = true`)

These are the example settings discussed during learning. Confirm that the bucket and KMS key exist in your AWS account before using them. Do not assume they have been created.

## Backend configuration

`backend.tf` declares the backend type. `backend.hcl.example` contains example settings. Copy it to a local file such as `backend.hcl`, replace values as required, and keep the local file out of Git if it contains environment-specific details.

Initialize with:

```bash
terraform init -backend-config=backend.hcl
```

Backend blocks cannot reference normal Terraform variables. The backend bucket must exist before `terraform init` can use it.

## Why each control matters

- **S3 versioning:** helps recover an earlier state object version after accidental changes.
- **SSE-KMS:** encrypts state using a KMS key that can be controlled through key policy and IAM.
- **S3 Block Public Access:** prevents accidental public exposure.
- **IAM least privilege:** restricts who can read, write, or delete state and lock objects.
- **S3 lockfile:** coordinates Terraform operations so two users do not modify the same state concurrently.

## Permissions to understand

The identity running Terraform generally needs the relevant S3 bucket/object permissions:
- `s3:ListBucket` on the state bucket.
- `s3:GetObject` and `s3:PutObject` on the state object.
- For the lock object, `s3:GetObject`, `s3:PutObject`, and `s3:DeleteObject`.
- KMS permissions appropriate to the key policy, commonly `kms:Encrypt`, `kms:Decrypt`, and `kms:GenerateDataKey`.

Apply least privilege to exact bucket, state-key, lock-key, and KMS resources. Validate permissions against the current Terraform/AWS backend documentation for your Terraform version.

## Locking lab

1. Open two terminals using the same working directory and backend.
2. Start a Terraform operation in terminal A.
3. While it holds the lock, attempt an operation in terminal B.
4. Confirm terminal B cannot proceed while the state is locked.
5. Let terminal A finish; retry terminal B.

Never manually delete a lock object unless you have confirmed no Terraform operation is active and understand the recovery procedure.

## Verify in AWS

Inspect the S3 bucket's versioning, default encryption (SSE-KMS), public access block, and object versions. Confirm the KMS key alias and its key policy. Check the `.tflock` behavior during concurrent operations.

## State security reminders

Terraform state can contain secrets and other sensitive values even when outputs are marked sensitive. Never commit state, plan files, credentials, or real variable files to Git.

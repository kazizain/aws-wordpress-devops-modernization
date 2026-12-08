# Decision log

| # | Chose | Rejected | Why | Cost / trade-off |
|---|---|---|---|---|
| 1 | EC2 with Docker Compose | AKS or EKS | Budget and account limits | One server, no horizontal scaling |
| 2 | MySQL container | Managed database (RDS) | Avoid extra cost | We own backups and patching |
| 3 | SSM Session Manager for access | SSH open to everyone | No public SSH needed | Deploy is still manual |
| 4 | Base image pinned by digest | Floating latest tag | Repeatable builds | Digest must be updated by hand |
| 5 | Non-root container on port 8080 | Root on port 80 | Less privilege | Extra Apache configuration |
| 6 | Docker volume for uploads | S3 or EFS | Simple on one server | Does not work across servers |
| 7 | Commit ID as image tag | Reusing one tag | Rollback to a known version | Old images use disk space |

# Architecture

## Before (Azure VMs)
```mermaid
flowchart LR
  U[User] --> G[Application Gateway] --> V[VM Scale Set: WordPress] --> D[MySQL Flexible Server]
```

## After (AWS)
```mermaid
flowchart LR
  U[User] -->|HTTP 80| S[Security Group] --> W[EC2: WordPress container 8080] --> D[MySQL container]
```

# Job Dispatch Network (Artiqora)
### Cloud & DevOps Engineering Portfolio Case Study

**Project:** Artiqora – Job Dispatch Network  
**Role:** Cloud & DevOps Engineer  
**Project period:** 2026  
**Live application:** https://artiqora.duckdns.org

---

## 1. Project Overview

Artiqora is a job dispatch network designed to connect customers with artisans and service providers.

My responsibility was to provision and configure the cloud infrastructure, containerize the application, and implement automated build and deployment workflows for the backend and frontend.

## 2. My Responsibilities

As the Cloud & DevOps Engineer, I worked on:

- AWS infrastructure provisioning using Terraform.
- Server configuration and Docker installation using Ansible.
- Docker containerization for backend and frontend services.
- Amazon Elastic Container Registry (ECR) for container image storage.
- GitHub Actions CI/CD workflows.
- AWS IAM and GitHub OpenID Connect (OIDC) authentication.
- AWS Systems Manager (SSM) for remote deployment.
- Docker Compose application deployment.
- Nginx reverse proxy and HTTPS configuration.
- Database backup before backend migrations.
- Application health checks and deployment rollback procedures.

## 3. Technology Stack

| Area | Technologies |
|---|---|
| Cloud | AWS |
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible |
| Containers | Docker, Docker Compose |
| Container Registry | Amazon ECR |
| CI/CD | GitHub Actions |
| Authentication | AWS IAM, OIDC |
| Remote Deployment | AWS Systems Manager |
| Web Server | Nginx |
| Application | Next.js, Node.js, Express |
| Database | PostgreSQL |
| Operating System | Amazon Linux 2023 |

## 4. Deployment Architecture

```text
        Application Source Code
             GitHub Repositories
                      |
                      v
             GitHub Actions
                      |
              Build and Verify
                      |
                      v
              AWS OIDC / IAM
                      |
                      v
             Amazon ECR
          Backend and Frontend
                      |
                      v
             AWS Systems Manager
                      |
                      v
                AWS EC2
                      |
                Docker Compose
                      |
          +-----------+-----------+
          |           |           |
       Frontend    Backend   PostgreSQL
          |
          v
      Nginx / HTTPS
          |
          v
     Live Application
```

## 5. CI/CD Implementation

Separate GitHub Actions workflows were implemented for the backend and frontend.

**Backend pipeline**
- Installs dependencies and verifies the application.
- Generates the Prisma client.
- Runs database migration checks.
- Performs type checking and build verification.
- Builds and pushes the backend Docker image to ECR.
- Deploys through AWS Systems Manager.
- Backs up the database before applying production migrations.
- Performs a health check and supports application-image rollback.

**Frontend pipeline**
- Installs dependencies.
- Runs TypeScript checks, linting and build verification.
- Builds and pushes the frontend Docker image to ECR.
- Deploys through AWS Systems Manager.
- Performs an application health check and supports application-image rollback.

Both pipelines use a shared deployment lock on the EC2 server to prevent overlapping deployments.

Deployment is configured for pushes to the `dev` branch after successful verification.

## 6. Security and Reliability

The implementation includes:

- GitHub OIDC authentication instead of storing long-lived AWS access keys in GitHub.
- IAM roles for controlled AWS access.
- AWS Systems Manager for remote deployment.
- Restricted SSH access through the infrastructure security group.
- Encrypted EC2 root storage.
- Database backup before backend migrations.
- Health checks and application-image rollback.
- Deployment locking to prevent concurrent deployment operations.

**Note:** Application-image rollback does not automatically reverse database migrations.

## 7. Project Outcome

- Successfully deployed the Artiqora application to AWS.
- Published the application through a domain with HTTPS.
- Implemented separate backend and frontend CI/CD workflows.
- Verified successful build and deployment runs.
- Established an automated deployment process from GitHub to AWS.

**Live application:** https://artiqora.duckdns.org

## 8. Portfolio Evidence

This repository contains supporting technical evidence:

| Folder | Evidence |
|---|---|
| `evidence/02-aws-infrastructure/` | EC2, ECR and SSM screenshots |
| `evidence/03-terraform/` | Terraform configuration |
| `evidence/04-ansible/` | Ansible playbook and documentation |
| `evidence/05-docker/` | Backend and frontend Dockerfiles |
| `evidence/06-cicd-backend/` | Backend CI/CD workflow |
| `evidence/07-cicd-frontend/` | Frontend CI/CD workflow |
| `evidence/09-live-application/` | Live application screenshot |

## 9. Professional Focus

I am developing my career in Cloud & DevOps Engineering, focusing on:

- AWS cloud infrastructure.
- Infrastructure as Code.
- Docker and containerization.
- CI/CD automation.
- Cloud deployment and operations.
- Application reliability and deployment security.

**This project demonstrates practical experience designing, deploying and automating a cloud-hosted application.**
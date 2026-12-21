
# Artiqora Ansible Configuration

## Purpose
Automate the initial configuration of the Artiqora staging server.

## Files

- `inventory.ini` - Defines the target EC2 server.
- `setup-server.yml` - Updates the system, installs Docker, and starts the Docker service.

## Target Environment

- OS: Amazon Linux 2023
- User: ec2-user
- Connection: SSH
- Authentication: Existing AWS EC2 key pair (`my-web`)

## Validation

```bash
ansible-playbook -i inventory.ini setup-server.yml --syntax-check
ansible-inventory -i inventory.ini --graph
```

## Deployment Status

Prepared locally. Execution will happen after AWS infrastructure provisioning.

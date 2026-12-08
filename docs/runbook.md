# Runbook

Connect: EC2 > Connect > SSM Session Manager, then:

    sudo -u ubuntu -i
    cd ~/aws-wordpress-devops-modernization

## Deploy
    git pull && sudo ./scripts/deploy.sh

## Roll back
    sudo docker images wordpress-modernized
    sudo ./scripts/deploy.sh <old-tag>

## If the site is down or CPU is high
    sudo docker ps
    sudo docker logs --tail 50 wordpress-app
    sudo docker stats --no-stream

## Teardown
Copy backups off the server, then terminate the EC2 instance and check that no volumes remain.

## Known gaps
Automated deploy fails (SSH timeout). No registry, Kubernetes or Terraform yet. Backup restore not tested.

# Docker Network Drivers — Terraform + Docker Swarm Hands-on

This repository contains Terraform modules to deploy a small AWS infrastructure (VPC, subnet, security group, and compute instances) and demonstrates a hands-on exercise with Docker networking, including overlay networks for multi-host container communication.

![Docker overlay demo](screenshort/docker-overlay-demo.png)

**Deploy the infrastructure**

- **Prerequisites:** Terraform, AWS credentials configured, and access to target AWS account.
- **Commands (from `environments/`):**

```bash
terraform init
terraform plan -out=tfplan
terraform apply "tfplan"
```

Modules used:
- `modules/networking` — creates VPC and public subnet
- `modules/security` — creates security group and outputs `security_group_id`
- `modules/compute` — launches instances (uses networking + security outputs)

**Docker networking hands-on (overlay)**

1. Install Docker on all nodes and enable the daemon.
2. Initialize a swarm on the manager node:

```bash
docker swarm init --advertise-addr <MANAGER-IP>
# on worker nodes, join the swarm using the token from the init output
docker swarm join --token <WORKER_TOKEN> <MANAGER-IP>:2377
```

3. Create an overlay network:

```bash
docker network create -d overlay test-net
```

4. Run containers attached to the overlay network (examples):

```bash
docker run -d --name alpine1 --network test-net alpine sleep 3600
docker run -d --name alpine2 --network test-net alpine sleep 3600
# exec into a container and inspect network
docker exec -it alpine1 sh -c "ip addr && ping -c 3 <alpine2-ip>"
```

5. Useful verification commands:

```bash
docker node ls
docker network ls
docker network inspect test-net
docker service ls   # if using services
docker ps -a
```

Notes:
- The image included shows `ip addr`, `docker network ls`, and ping tests between containers on the overlay network.

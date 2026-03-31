
# terraform-aws-swarm-cluster-sg

## Description

This Terraform module creates an AWS Security Group tailored for Docker Swarm clusters. It configures all required ingress and egress rules for Swarm management, gossip, and overlay networking, following best practices for secure intra-cluster communication.

## Usage

```hcl
module "swarm_cluster_sg" {
	source      = "DevJulianSalas/swarm-cluster-sg/aws"
	version     = "1.0.0"

	name        = "swarm"
	environment = "prod"
	tenant      = "mytenant" # optional
	vpc_id      = "vpc-xxxxxxx"
	tags = {
		Project = "Swarm"
		Owner   = "me"
	}
}
```

## Inputs

| Name        | Description                                 | Type         | Default | Required |
|-------------|---------------------------------------------|--------------|---------|----------|
| name        | Base name for resources                     | string       | n/a     | yes      |
| environment | Environment (dev, staging, prod)            | string       | n/a     | yes      |
| tenant      | Tenant or project identifier                | string       | null    | no       |
| vpc_id      | VPC ID where the security group will be created | string   | n/a     | yes      |
| tags        | Map of tags to assign to resources          | map(string)  | {}      | no       |

## Outputs

| Name              | Description                |
|-------------------|---------------------------|
| security_group_id | ID of the security group  |

## Module Structure

```
.
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
└── README.md
```

## Notes

- All ingress rules are restricted to the security group itself (intra-cluster communication only).
- Egress is open to all by default (required for pulling images, etc.).
- For production, consider restricting egress further using VPC endpoints.
- Compatible with Terraform >= 1.3.0 and AWS provider >= 4.0.

## License

MIT License
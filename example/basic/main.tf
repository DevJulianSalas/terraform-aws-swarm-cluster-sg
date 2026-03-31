module "swarm_cluster_sg" {
	source      = "../../"
	name        = "swarm"
	environment = "dev"
	vpc_id      = "vpc-xxxxxxxx"
}

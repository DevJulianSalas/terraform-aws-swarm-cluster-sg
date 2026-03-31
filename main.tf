locals {
  name_prefix = join("-", compact([
    var.tenant,
    var.environment,
    var.name
  ]))
}

resource "aws_security_group" "this" {
  name        = "${local.name_prefix}-sg" 
  description = "Docker Swarm security group"
  vpc_id      = var.vpc_id

  tags = var.tags
}

# Swarm management (manager only, but allowed inside cluster)
resource "aws_security_group_rule" "swarm_management" {
  type                     = "ingress"
  from_port                = 2377
  to_port                  = 2377
  protocol                 = "tcp"
  security_group_id        = aws_security_group.this.id
  source_security_group_id = aws_security_group.this.id
}

# Gossip TCP
resource "aws_security_group_rule" "gossip_tcp" {
  type                     = "ingress"
  from_port                = 7946
  to_port                  = 7946
  protocol                 = "tcp"
  security_group_id        = aws_security_group.this.id
  source_security_group_id = aws_security_group.this.id
}

# Gossip UDP
resource "aws_security_group_rule" "gossip_udp" {
  type                     = "ingress"
  from_port                = 7946
  to_port                  = 7946
  protocol                 = "udp"
  security_group_id        = aws_security_group.this.id
  source_security_group_id = aws_security_group.this.id
}

# VXLAN overlay network
resource "aws_security_group_rule" "vxlan" {
  type                     = "ingress"
  from_port                = 4789
  to_port                  = 4789
  protocol                 = "udp"
  security_group_id        = aws_security_group.this.id
  source_security_group_id = aws_security_group.this.id
}

# Allow all egress (required for pulling images) improve by using aws endpoints
resource "aws_security_group_rule" "egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  security_group_id = aws_security_group.this.id
  cidr_blocks       = ["0.0.0.0/0"]
}
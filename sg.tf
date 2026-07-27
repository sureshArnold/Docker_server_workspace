resource "aws_security_group" "docker" {
  count = length(var.sg_inbound_rules)+length(var.sg_outbound_rules) > 0 ? 1 : 0
  name  = "${var.security_group_name}-docker"
  description = "Security group for the WebApp instance"
}

resource "aws_security_group_rule" "inbound" {
  count = length(var.sg_inbound_rules)

  type              = "ingress"
  security_group_id = aws_security_group.docker[0].id

  from_port   = var.sg_inbound_rules[count.index].from_port
  to_port     = var.sg_inbound_rules[count.index].to_port
  protocol    = var.sg_inbound_rules[count.index].protocol
  cidr_blocks = var.sg_inbound_rules[count.index].cidr_blocks
}

resource "aws_security_group_rule" "docker_inbound" {
 
  count = length(var.sg_inbound_rules) > 0 ? 1 : 0
  type              = "ingress"
  from_port         = var.sg_inbound_rules[count.index].from_port
  to_port           = var.sg_inbound_rules[count.index].to_port
  protocol          = var.sg_inbound_rules[count.index].protocol
  source_security_group_id = data.terraform_remote_state.Jenkins.outputs.jenkins_security_group
  security_group_id = aws_security_group.docker[0].id
}

resource "aws_security_group_rule" "docker_outbound" {
  count = length(var.sg_outbound_rules) > 0 ? 1 : 0
  type              = "egress"
  from_port         = var.sg_outbound_rules[count.index].from_port
  to_port           = var.sg_outbound_rules[count.index].to_port
  protocol          = var.sg_outbound_rules[count.index].protocol
  cidr_blocks       = var.sg_outbound_rules[count.index].cidr_blocks
  security_group_id = aws_security_group.docker[0].id
}


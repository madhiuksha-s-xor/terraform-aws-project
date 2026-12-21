moved {
  from = aws_vpc_security_group_ingress_rule.ssh
  to   = aws_vpc_security_group_ingress_rule.ingress["ssh"]
}
resource "aws_security_group" "ec2_sg" {
  name        = "terraform-ec2-sg"
  description = "Allow SSH access to EC2"
  vpc_id      = var.vpc_id

  tags = {
    Name = "terraform-ec2-sg"
  }
}

variable "ingress_rules" {
  type = map(object({
    port        = number
    description = string
  }))

  default = {
    ssh = {
      port        = 22
      description = "SSH access"
    }
  }
}

resource "aws_vpc_security_group_ingress_rule" "ingress" {
  for_each = var.ingress_rules

  security_group_id = aws_security_group.ec2_sg.id
  cidr_ipv4         = var.ssh_cidr
  from_port         = each.value.port
  to_port           = each.value.port
  ip_protocol       = "tcp"
  description       = each.value.description
}
resource "aws_vpc_security_group_egress_rule" "outbound" {
  security_group_id = aws_security_group.ec2_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  description       = "Allow outbound traffic"
}


# create web security group
resource "aws_security_group" "web" {
  vpc_id      = aws_vpc.nteir.id
  name        = var.web_security_group.name
  description = var.web_security_group.description
  depends_on  = [aws_vpc.nteir]
}

# ingress rules
resource "aws_vpc_security_group_ingress_rule" "web" {
  count = length(var.web_security_group.inbound_rules)
  # protocol          = var.web_security_group.inbound_rules[count.index].protocol
  cidr_ipv4         = var.web_security_group.inbound_rules[count.index].source
  from_port         = var.web_security_group.inbound_rules[count.index].port
  to_port           = var.web_security_group.inbound_rules[count.index].port
  description       = var.web_security_group.inbound_rules[count.index].description
  ip_protocol       = var.web_security_group.inbound_rules[count.index].protocol
  depends_on        = [aws_security_group.web]
  security_group_id = aws_security_group.web.id
}

resource "aws_vpc_security_group_egress_rule" "web" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  depends_on        = [aws_security_group.web]
}
# create app security group

resource "aws_security_group" "app" {
  vpc_id      = aws_vpc.nteir.id
  name        = var.app_security_group.name
  description = var.app_security_group.description
  depends_on  = [aws_vpc.nteir]
}
resource "aws_vpc_security_group_ingress_rule" "app" {
  count             = length(var.app_security_group.inbound_rules)
  ip_protocol       = var.app_security_group.inbound_rules[count.index].protocol
  cidr_ipv4         = var.app_security_group.inbound_rules[count.index].source
  from_port         = var.app_security_group.inbound_rules[count.index].port
  to_port           = var.app_security_group.inbound_rules[count.index].port
  description       = var.app_security_group.inbound_rules[count.index].description
  depends_on        = [aws_security_group.app]
  security_group_id = aws_security_group.app.id
}

resource "aws_vpc_security_group_egress_rule" "app" {
  security_group_id = aws_security_group.app.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  depends_on        = [aws_security_group.app]
}

# create database security group

resource "aws_security_group" "db" {
  vpc_id      = aws_vpc.nteir.id
  name        = var.db_security_group.name
  description = var.db_security_group.description
  depends_on  = [aws_vpc.nteir]
}
resource "aws_vpc_security_group_ingress_rule" "db" {
  count             = length(var.db_security_group.inbound_rules)
  ip_protocol       = var.db_security_group.inbound_rules[count.index].protocol
  cidr_ipv4         = var.db_security_group.inbound_rules[count.index].source
  from_port         = var.db_security_group.inbound_rules[count.index].port
  to_port           = var.db_security_group.inbound_rules[count.index].port
  description       = var.db_security_group.inbound_rules[count.index].description
  depends_on        = [aws_security_group.db]
  security_group_id = aws_security_group.db.id
}

resource "aws_vpc_security_group_egress_rule" "db" {
  security_group_id = aws_security_group.db.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  depends_on        = [aws_security_group.db]
}



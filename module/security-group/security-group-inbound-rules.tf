resource "aws_vpc_security_group_ingress_rule" "sg_ingresss_rules" {
  count                        = length(var.inbound_rules)
  description                  = var.sg_description
  security_group_id            = aws_security_group.security_group.id
  ip_protocol                  = var.inbound_rules[count.index].protocol
  from_port                    = var.inbound_rules[count.index].port == 0 ? null : var.inbound_rules[count.index].port
  to_port                      = var.inbound_rules[count.index].port == 0 ? null : var.inbound_rules[count.index].port
  referenced_security_group_id = try(var.inbound_rules[count.index].source_security_group_ids, null)
  prefix_list_id               = try(var.inbound_rules[count.index].source_prefix_list_ids, null)
  cidr_ipv4                    = try(var.inbound_rules[count.index].source_cidr_ipv4, null)
}

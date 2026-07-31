resource "aws_vpc_security_group_egress_rule" "sg_egress_rule" {
  count                        = length(var.outbound_rules)
  description                  = var.sg_description
  security_group_id            = aws_security_group.security_group.id
  ip_protocol                  = var.outbound_rules[count.index].protocol
  from_port                    = var.outbound_rules[count.index].port == 0 ? null : var.outbound_rules[count.index].port
  to_port                      = var.outbound_rules[count.index].port == 0 ? null : var.outbound_rules[count.index].port
  referenced_security_group_id = try(var.outbound_rules[count.index].source_security_group_ids, null)
  prefix_list_id               = try(var.outbound_rules[count.index].source_prefix_list_ids, null)
  cidr_ipv4                    = try(var.outbound_rules[count.index].source_cidr_ipv4, null)
}

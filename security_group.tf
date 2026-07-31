module "sg_ec2_demo" {
  source = "./module/security-group"

  sg_name        = "test"
  sg_description = "this test"
  vpc_id         = aws_vpc.vpc_test.id

  general_name = "sg_demo"

  inbound_rules = [
    {
      protocol         = "TCP"
      port             = "8080"
      source_cidr_ipv4 = var.cidr_vpc
    },
    {
      protocol         = "TCP"
      port             = "9800"
      source_cidr_ipv4 = var.cidr_vpc
    }
  ]
  outbound_rules = [
    {
      protocol         = "-1"
      port             = 0
      source_cidr_ipv4 = "0.0.0.0/0"
    }
  ]

}

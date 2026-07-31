resource "aws_security_group" "security_group" {
  vpc_id      = var.vpc_id
  name        = var.sg_name
  description = var.sg_description

  tags = {
    Name = var.general_name
  }
}

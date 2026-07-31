resource "aws_instance" "ec2demo" {
  ami           = "ami-08f7728dd7f3e0312"
  instance_type = "t3.micro"

  availability_zone = "ap-southeast-3a"
  security_groups   = [module.sg_ec2_demo.security_group_id]

  subnet_id = aws_subnet.private_subnet_a.id


  tags = merge(var.tags_general,
    { Name = "ec2-app-a"
  })
}

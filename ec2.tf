variable "instances" {
  description = "value"
  default     = ["hola", "quetal"]
  type        = set(string)

}

resource "aws_instance" "ec2_public" {
  for_each               = var.instances
  ami                    = "ami-050145580e30db1b3"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public-subnet.id
  key_name               = data.aws_key_pair.mykey.key_name
  vpc_security_group_ids = [aws_security_group.security_group.id]
  tags = {
    Name = each.value
  }
}

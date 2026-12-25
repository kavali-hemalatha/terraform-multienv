resource "aws_instance" "roboshop" {
  ami = "ami-0055977a6e828a4f4"
  instance_type = var.instance_type
  vpc_security_group_ids = [ aws_security_group.roboshop.id ]
  tags = {
    Name = "tfvars-${var.environment}"
    Project = "roboshop"
  }
}

resource "aws_security_group" "roboshop" {
  name = "allow-all-${var.environment}"
  description = "Allow TLS inbound and outbound traffic"

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
    ipv6_cidr_blocks = [ "::/0" ]
  }
  ingress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
    ipv6_cidr_blocks = [ "::/0" ]
  }
}
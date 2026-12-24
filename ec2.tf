# key pair (login)
resource "aws_key_pair" "my_key" {
  key_name = "${var.env}-terra-key-ec2"
  public_key = file("terra-key-ec2.pub")

} 

# VPC & Security Group
resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}

resource "aws_security_group" "my_security_group" {
    name = "${var.env}-automate-sg"
    description = "this will add a tf generated security group."
    vpc_id = aws_default_vpc.default.id 

    # inbound rules
    ingress{
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "SSH Open"
    }

    ingress{
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "HTTP Open"
    }

    ingress{
      from_port = 8000
      to_port = 8000
      protocol = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Flask App"
    }

    # outboud rules
    egress{
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
      Name = "${var.env}-automate-sg"
    }
}

# ec2 instance
resource "aws_instance" "my_instance" {
  # count = 2 # meta argument
  for_each = tomap({
    local-terra-server-gp2 = "gp2"
    local-terra-server-gp3 = "gp3"
  })

  depends_on = [ aws_security_group.my_security_group, aws_key_pair.my_key ]

  key_name = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_security_group.name]
  instance_type = var.ec2_instance_type
  ami = var.ec2_ami_id #ubuntu
  user_data = file("install_nginx.sh")

  root_block_device {
    volume_size = var.env == "prd" ? 10 : var.ec2_default_root_storage_size
    volume_type = each.value
  }

  tags = {
    Name = each.key
  }

}

# resource "aws_instance" "my_new_instance" {
#   ami = "unknown"
#   instance_type = "unknown"
# }
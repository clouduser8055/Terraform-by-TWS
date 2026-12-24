variable "ec2_instance_type" {
  default = "t3.micro"
  type = string
}

variable "ec2_default_root_storage_size" {
  default = 8
  type = number
}

variable "ec2_root_storage_type" {
  default = "gp3"
  type = string
}

variable "ec2_ami_id" {
  default = "ami-0e3c0368ae603fc18"
  type = string
}

variable "env" {
  default = "production"
  type = string
}
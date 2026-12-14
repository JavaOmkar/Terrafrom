variable "ami" {
  default = ""
}

variable "instance_type" {
  default = ""
}

variable "env" {
  default = "dev"
}

variable "vpc_id" {
  default = ""
}

output "public_ip" {
  value = aws_instance.my_instance.public_ip
}

output "arn" {
  value = aws_instance.my_instance.arn
}
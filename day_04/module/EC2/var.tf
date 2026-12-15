variable "ami_id" {
  default = "ami-0b987af074c2b722b"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  default = "id_gauri"
}

variable "project" {
  default = "CBZ"
}

variable "env" {
  default = "dev"
}

variable "vpc_id" {}

variable "subnet_id" {}
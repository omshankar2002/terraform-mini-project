variable "my-env" {
  description = "The environment is for infra"
  type        = string
}

variable "ami_id" {
  description = "The AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "The instance type for the EC2 instance"
  type        = string
}

variable "instance_count" {
  description = "The number of EC2 instances to create"
  type        = number
}
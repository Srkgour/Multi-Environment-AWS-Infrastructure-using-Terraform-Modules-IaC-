variable "env" {
    description = "this is the enviroment for my infra"
    type = string
}
variable "instance_count" {
    description = "this is the number of instance"
    type = number
  
}


variable "ec2_ami_id" {
    description = "this is the ec2 ami id"
    type = string
  
}

variable "aws_ec2_instance" {
    description = "this is the type of instance"
    type = string
  
}

variable "bucket_name" {
  description = "this is the bucket name"
  type = string
}

variable "hash_key" {

    description = "this the hash key for dynamodb infra"
    type = string
  
}
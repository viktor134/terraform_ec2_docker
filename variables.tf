variable "aws_region" {
  type = string   
  description = "east1"
  default     = "us-east-2"
}

variable "instance_type" {
   type = string
  description = "my ec2 instance"
  default     = "t3.micro"
  
}

variable "environment" {
    type  = string
    description = "Dev env"
    default = "Dev"
  
}

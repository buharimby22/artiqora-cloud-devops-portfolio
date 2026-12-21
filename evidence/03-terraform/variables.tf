
variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "artiqora"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "staging"
}

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "my_ip" {
  description = "Your public IP address in CIDR notation"
  type        = string
}

variable "key_name" {
  description = "Existing AWS EC2 key pair"
  type        = string
  default     = "my-web"
}

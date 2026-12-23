variable "name_prefix" {
  description = "Prefix for resource name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the security group"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID to launch the instance in"
  type        = string
}

variable "instance_profile_name" {
  description = "IAM instances profile to attach to the instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "app_port" {
  description = "Port the vulnerable app listens on"
  type        = number
  default     = 80
}

variable "allowed_cidr" {
  description = "CIDR allowed to reach the app"
  type        = string
}

variable "http_tokens" {
  description = "IMDS token mode: optional = IMDSv1 allowed, required = IMDSv2 only"
  type        = string
  default     = "optional"

  validation {
    condition     = contains(["optional", "required"], var.http_tokens)
    error_message = "http_tokens must be \"optional\" or \"required\"."
  }
}
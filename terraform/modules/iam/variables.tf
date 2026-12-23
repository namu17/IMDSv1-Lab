variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "policy_arns" {
  description = "Managed Policy ARNs to attach to the EC2 Role"
  type        = list(string)
  default     = []
}
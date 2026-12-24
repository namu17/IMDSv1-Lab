variable "region" {
  description = "AWS Region"
  type        = string
  default     = "ap-northeast-2"
}

variable "project" {
  description = "Project Name"
  type        = string
  default     = "imdsv1-lab"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "http_tokens" {
  description = "IMDS token mode"
  type        = string
  default     = "optional"
}

variable "allowed_cidr" {
  description = "CIDR allowed to reach the app"
  type        = string
}
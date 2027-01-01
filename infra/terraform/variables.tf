variable "project_name" {
  type    = string
  default = "accesshub"
}

variable "aws_region" {
  type = string
}

variable "environment" {
  type = string
}

variable "arn_role" {
  type = string
}

variable "lambda_runtime" {
  type    = string
  default = "java21"
}

variable "lambda_architecture" {
  type    = string
  default = "arm64"
}

variable "lambda_memory_mb" {
  type    = number
  default = 128
}

variable "lambda_timeout_seconds" {
  type    = number
  default = 10
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "ami" {
  description = "AMI id (choose appropriate AMI for your region, e.g. Amazon Linux 2)"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing EC2 key pair name to use for SSH"
  type        = string
}

variable "image" {
  description = "Container image (including registry), e.g. ghcr.io/owner/repo"
  type        = string
}

variable "image_tag" {
  description = "Image tag to deploy"
  type        = string
  default     = "latest"
}

variable "ghcr_username" {
  description = "GHCR username for docker login (used in user_data)"
  type        = string
}

variable "ghcr_token" {
  description = "GHCR token or PAT (sensitive)"
  type        = string
  sensitive   = true
}

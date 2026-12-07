variable "project" {
  type        = string
}

variable "environment" {
  type        = string
}

variable "sg_name" {
  type        = string
}

variable "vpc_id" {
    description = "The ID of the VPC to peer with"
    type        = string
    default     = ""
}
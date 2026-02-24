variable "region" { description = "AWS Region" }
variable "profile" { description = "AWS CLI profile" }
variable "cluster_name" { description = "EKS Cluster name" }

variable "vpc_cidr" {}
variable "public_subnets" { type = list(string) }
variable "private_subnets" { type = list(string) }
variable "azs" {
  description = "List of availability zones"
  type        = list(string)
  default     = []
}

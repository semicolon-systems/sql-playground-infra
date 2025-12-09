variable "aws_region" {
  default = "us-east-1"
}

variable "db_password" {
  sensitive = true
  type      = string
}

variable "rds_instance_class" {
  default = "db.t3.micro"
}

variable "rds_storage_gb" {
  default = 20
}

variable "redis_node_type" {
  default = "cache.t3.micro"
}

variable "redis_num_nodes" {
  default = 1
}

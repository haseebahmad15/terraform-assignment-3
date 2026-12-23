# ---------------------------------------------------------------
# Input variables
# ---------------------------------------------------------------
variable "aws_region" {
  description = "AWS region where all resources are created"
  type        = string
  default     = "ap-southeast-2"
}

variable "project_name" {
  description = "Prefix used for naming all resources"
  type        = string
  default     = "haseeb-tf-assignment3"
}

variable "instance_type" {
  description = "EC2 instance type (free-tier eligible)"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_class" {
  description = "RDS instance class (free-tier eligible)"
  type        = string
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "Initial database name created inside MySQL"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Master username for the MySQL database"
  type        = string
  default     = "admin"
}

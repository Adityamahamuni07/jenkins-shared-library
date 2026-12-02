locals {
  instance_name = "${var.environment}-web-server"

  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

locals {
  common_names = "${var.project}-${var.environment}-${var.sg_name}"
  common_tags = {
    project     = var.project
    environment = var.environment
    terraform   = "true"
    Name        = local.common_names
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
}

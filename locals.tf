locals {
    common_names = "${var.project}-${var.environment}-${var.sg_name}"
    common_tags = {
        project     = var.project
        environment = var.environment
        terraform   = "true"
        Name        = local.common_names
    }
}

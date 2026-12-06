resource "aws_security_group" "main" {
  name        = local.common_names
  description = "Allow traffic for ${var.sg_name} for the project ${var.project} in ${var.environment} environment"
  vpc_id      = data.ssm_parameter.vpc_id.value

  tags = merge (
    var.sg_tags,
    local.common_tags,
    {
        Name = local.common_names
    }
  )
}
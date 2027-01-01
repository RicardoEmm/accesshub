resource "aws_cloudwatch_log_group" "access" {
  for_each = local.lambdas

  name              = "/aws/lambda/${local.prefix}-${each.key}"
  retention_in_days = 14
}

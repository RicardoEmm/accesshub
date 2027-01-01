resource "aws_lambda_function" "lambdas" {
  for_each = local.lambdas

  function_name = "${local.prefix}-${each.key}"
  role          = var.arn_role
  runtime       = var.lambda_runtime
  handler       = each.value.handler
  architectures = [var.lambda_architecture]

  filename         = each.value.filename
  source_code_hash = filebase64sha256(each.value.filename)

  memory_size = var.lambda_memory_mb
  timeout     = var.lambda_timeout_seconds

  depends_on = [
    aws_cloudwatch_log_group.access
  ]
}

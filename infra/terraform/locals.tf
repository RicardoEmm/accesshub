locals {
  prefix = "${var.project_name}-${var.environment}"

  jar_prefix     = "${path.module}/../../services"
  handler_prefix = "com.ricardoemm.accesshub"

  lambdas = {
    HealthHandler = {
      method   = "GET",
      path     = "/health",
      filename = "${local.jar_prefix}/catalog-api/target/catalog-api.jar"
      handler  = "${local.handler_prefix}.catalog.api.handler.HealthHandler"
    }
  }
}

data "aws_s3_bucket" "state_bucket" {
  count    = local.enable_alerts ? 1 : 0
  provider = aws.alerts

  bucket = var.state_bucket_name
}

resource "aws_lambda_permission" "allow_s3" {
  count    = local.enable_alerts ? 1 : 0
  provider = aws.alerts

  statement_id   = "AllowExecutionFromTerraformStateBucket"
  action         = "lambda:InvokeFunction"
  function_name  = aws_lambda_function.state_alert[0].function_name
  principal      = "s3.amazonaws.com"
  source_arn     = data.aws_s3_bucket.state_bucket[0].arn
  source_account = data.aws_caller_identity.current.account_id
}

resource "aws_s3_bucket_notification" "state_change" {
  count    = local.enable_alerts ? 1 : 0
  provider = aws.alerts

  bucket = data.aws_s3_bucket.state_bucket[0].id

  lambda_function {
    lambda_function_arn = aws_lambda_function.state_alert[0].arn
    events              = ["s3:ObjectCreated:*"]
    filter_prefix       = "workspaces/"
    filter_suffix       = ".tfstate"
  }

  depends_on = [
    aws_lambda_permission.allow_s3
  ]
}
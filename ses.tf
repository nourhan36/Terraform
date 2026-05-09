resource "aws_ses_email_identity" "sender" {
  count    = local.enable_alerts ? 1 : 0
  provider = aws.alerts

  email = var.ses_email
}
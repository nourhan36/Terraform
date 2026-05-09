data "archive_file" "lambda_zip" {
  count       = local.enable_alerts ? 1 : 0
  type        = "zip"
  source_file = "${path.module}/lambda/send_email.py"
  output_path = "${path.module}/lambda/send_email.zip"
}

resource "aws_iam_role" "lambda_role" {
  count = local.enable_alerts ? 1 : 0

  name = "${var.project}-state-alert-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = local.tags
}

resource "aws_iam_role_policy_attachment" "lambda_basic" {
  count = local.enable_alerts ? 1 : 0

  role       = aws_iam_role.lambda_role[0].name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_iam_role_policy" "lambda_ses" {
  count = local.enable_alerts ? 1 : 0

  name = "${var.project}-state-alert-ses-policy"
  role = aws_iam_role.lambda_role[0].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ses:SendEmail",
          "ses:SendRawEmail"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_lambda_function" "state_alert" {
  count    = local.enable_alerts ? 1 : 0
  provider = aws.alerts

  function_name    = "${var.project}-terraform-state-alert"
  role             = aws_iam_role.lambda_role[0].arn
  handler          = "send_email.lambda_handler"
  runtime          = "python3.12"
  filename         = data.archive_file.lambda_zip[0].output_path
  source_code_hash = data.archive_file.lambda_zip[0].output_base64sha256
  timeout          = 30

  environment {
    variables = {
      FROM_EMAIL = var.ses_email
      TO_EMAIL   = var.ses_email
    }
  }

  tags = local.tags

  depends_on = [
    aws_iam_role_policy_attachment.lambda_basic,
    aws_iam_role_policy.lambda_ses
  ]
}
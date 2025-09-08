locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

# SSM Automation'ın kullanacağı rol
resource "aws_iam_role" "automation_execution" {
  name = "${local.name_prefix}-ssm-automation-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = { Service = "ssm.amazonaws.com" },
      Action   = "sts:AssumeRole"
    }]
  })
  tags = var.tags
}

resource "aws_iam_policy" "automation_ecs_policy" {
  name        = "${local.name_prefix}-automation-ecs-policy"
  description = "SSM Automation -> ECS UpdateService/DescribeServices"
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect   = "Allow",
      Action   = [
        "ecs:UpdateService",
        "ecs:DescribeServices"
      ],
      Resource = "*"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "automation_attach" {
  role       = aws_iam_role.automation_execution.name
  policy_arn = aws_iam_policy.automation_ecs_policy.arn
}

# EventBridge'in SSM Automation'ı başlatması için rol
resource "aws_iam_role" "events_invoke" {
  name = "${local.name_prefix}-events-ssm-invoke-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = { Service = "events.amazonaws.com" },
      Action   = "sts:AssumeRole"
    }]
  })
  tags = var.tags
}

resource "aws_iam_policy" "events_start_automation" {
  name        = "${local.name_prefix}-events-start-automation"
  description = "EventBridge -> ssm:StartAutomationExecution (+ iam:PassRole)"
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      { Effect = "Allow", Action = ["ssm:StartAutomationExecution"], Resource = "*" },
      { Effect = "Allow", Action = ["iam:PassRole"],                Resource = "*" }
    ]
  })
}



resource "aws_iam_role_policy_attachment" "events_attach" {
  role       = aws_iam_role.events_invoke.name
  policy_arn = aws_iam_policy.events_start_automation.arn
}

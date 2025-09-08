terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "iam" {
  source       = "../../modules/iam"
  project_name = var.project_name
  environment  = var.environment
  tags         = var.tags
}

module "ssm_automation" {
  source                     = "../../modules/ssm_automation"
  project_name               = var.project_name
  environment                = var.environment
  automation_assume_role_arn = module.iam.automation_execution_role_arn
  tags                       = var.tags
}

module "notifications" {
  source             = "../../modules/sns_chatbot"
  project_name       = var.project_name
  environment        = var.environment
  notification_email = var.notification_email
  tags               = var.tags
}

module "events" {
  source                     = "../../modules/eventbridge"
  project_name               = var.project_name
  environment                = var.environment
  

  ssm_document_name          = module.ssm_automation.ssm_document_name
  ssm_document_arn           = module.ssm_automation.ssm_document_arn
  

  automation_assume_role_arn = module.iam.automation_execution_role_arn
  events_invoke_role_arn     = module.iam.events_invoke_role_arn

  ecs_cluster_name           = var.ecs_cluster_name
  ecs_service_name           = var.ecs_service_name

  alarm_arn                  = module.alarms.ecs_running_alarm_arn   

  tags = var.tags
}


module "alarms" {
  source       = "../../modules/cloudwatch_alarms"
  project_name = var.project_name
  environment  = var.environment

  ecs_cluster_name = var.ecs_cluster_name
  ecs_service_name = var.ecs_service_name

  alarm_actions_sns_topic_arn = module.notifications.sns_topic_arn

  # ALB alarmını kapatıyoruz
  enable_alb_5xx              = false
  alb_load_balancer_full_name = ""
}


module "ecs" {
  source            = "../../modules/ecs_sample"
  project_name      = var.project_name
  environment       = var.environment
  aws_region        = var.aws_region

  ecs_cluster_name  = var.ecs_cluster_name
  ecs_service_name  = var.ecs_service_name

  tags = var.tags
}

terraform {
  backend "s3" {
    bucket         = "terraform-state-fargate-sandbox"
    dynamodb_table = "terraform-state-fargate-sandbox"
    encrypt        = true
    key            = "dev-sns.tfstate"
    region         = "us-east-1"
  }
}

provider "aws" {
  allowed_account_ids = [var.account_id]
  region              = var.region
}

module "sns_dev_alerts" {
  source = "../../modules/sns"

  account_id = var.account_id
  env        = var.env
  project    = var.project
  region     = var.region

  topic_name = "udemy-dev-alerts"

  subscriptions = {
    sergii = {
      protocol = "email"
      endpoint = "@gmail.com"
    },
  }
}

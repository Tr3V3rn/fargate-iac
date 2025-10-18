locals {
  name_prefix = format("%s-%s", var.project, var.env)
}

terraform {
  backend "s3" {
    bucket         = "terraform-state-fargate-sandbox"
    dynamodb_table = "terraform-state-fargate-sandbox"
    encrypt        = true
    key            = "dev-sqs.tfstate"
    region         = "us-east-1"
  }
}

provider "aws" {
  allowed_account_ids = [var.account_id]
  region              = var.region
}

module "sqs" {
  source = "../../modules/sqs"

  account_id           = var.account_id
  env                  = var.env
  project              = var.project
  region               = var.region

  queue_tuples = [
    ["sample_queue", 0]
  ]
}

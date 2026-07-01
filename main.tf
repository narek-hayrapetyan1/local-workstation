terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

locals {
  server_root = "${path.module}/simulated_server"
  logs_dir    = "${local.server_root}/logs"
  config_dir  = "${local.server_root}/config"
}

resource "local_file" "server_root_marker" {
  filename = "${local.server_root}/.terraform_keep"
  content  = "Simulated server root managed by Terraform.\n"
}

resource "local_file" "logs_dir_marker" {
  filename = "${local.logs_dir}/.terraform_keep"
  content  = "Logs directory managed by Terraform.\n"
}

resource "local_file" "config_dir_marker" {
  filename = "${local.config_dir}/.terraform_keep"
  content  = "Config directory managed by Terraform.\n"
}

resource "local_file" "system_state" {
  filename = "${local.config_dir}/system_state.json"
  content = jsonencode({
    environment = "local_dev"
    status      = "provisioned"
  })
}

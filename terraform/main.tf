
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }

  required_version = ">= 1.0"
}

provider "local" {}

resource "local_file" "app_config" {
  filename = "${path.module}/app_config.json"

  content = jsonencode({
    project_name = var.project_name
    version      = var.project_version
    author       = var.author
  })
}

resource "local_file" "deploy_directory" {
  filename = "${path.module}/deploy/.gitkeep"
  content  = ""
}

resource "local_file" "configs_directory" {
  filename = "${path.module}/configs/.gitkeep"
  content  = ""
}

resource "local_file" "logs_directory" {
  filename = "${path.module}/logs/.gitkeep"
  content  = ""
}

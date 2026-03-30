terraform {
  required_providers {
    http = {
      source  = "hashicorp/http"
      version = "~> 3.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

variable "openfaas_url" {
  default = "http://localhost:8080"
}

variable "openfaas_password" {
  default = "admin123"
}

variable "function_image" {
  default = "vedadweep/hello-python:latest"
}

variable "function_name" {
  default = "hello-python"
}

resource "null_resource" "deploy_function" {
  provisioner "local-exec" {
    command = <<EOT
curl -X POST ${var.openfaas_url}/system/functions \
  -u admin:${var.openfaas_password} \
  -H "Content-Type: application/json" \
  -d "{\"service\":\"${var.function_name}\",\"image\":\"${var.function_image}\",\"namespace\":\"openfaas-fn\"}"
EOT
  }
}
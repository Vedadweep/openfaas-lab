terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

variable "openfaas_url" {}
variable "openfaas_password" {}
variable "function_image" { default = "vedadweep/hello-python:latest" }
variable "function_name" { default = "hello-python" }

resource "null_resource" "deploy_function" {
  provisioner "local-exec" {
    command = "curl -X POST ${var.openfaas_url}/system/functions -u admin:${var.openfaas_password} -H 'Content-Type: application/json' -d '{\"service\":\"${var.function_name}\",\"image\":\"${var.function_image}\",\"namespace\":\"openfaas-fn\"}'"
  }
}
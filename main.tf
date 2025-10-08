terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

provider "null" {}

resource "null_resource" "curl_request" {
  provisioner "local-exec" {
    command = "curl https://example.com"
  }
}

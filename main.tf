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
    command = "curl https://c102-e.eu-fr2.containers.cloud.ibm.com:30541 -v"
  }
}

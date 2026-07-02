terraform {

  backend "s3" {

    bucket         = "terraform-demo-state-1-bucket-12345"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true

  }

}
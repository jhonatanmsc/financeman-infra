terraform {
  backend "s3" {
    bucket         = "backend-app-terraform-state-015074557437"
    key            = "dev/backend/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

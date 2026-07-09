terraform {
 backend "s3" {
     bucket = "katgal588-tf-state"
     key = "terraform/dev/terraform.tfstate"
     region = "ap-south-1"
     dynamodb_table = "terraform-lock-table"
     encrypt = true
}
}



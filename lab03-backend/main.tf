resource  "aws_s3_bucket" "tf_state" {
bucket = "katgal588-tf-state"

tags = {
Name = "Terraform State Bucket" 
}
}

resource "aws_s3_bucket_versioning" "versioning" {
bucket = aws_s3_bucket.tf_state.id

versioning_configuration {
status = "Enabled"
}
}

resource "aws_dynamodb_table" "lock_table" {
name = "terraform-lock-table"
billing_mode = "PAY_PER_REQUEST"
hash_key = "LockID"

attribute {
name = "LockID"
type = "S"
}
}



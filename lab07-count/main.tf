resource "aws_s3_bucket" "demo" {

  count = 3

  bucket = "katgal-count-demo-${count.index}-588"

  tags = {
    Name = "Bucket-${count.index}"
  }
}

locals {

  buckets = {

    dev  = "katgal-dev-588"

    qa   = "katgal-qa-588"

    prod = "katgal-prod-588"

  }

}

resource "aws_s3_bucket" "demo" {

  for_each = local.buckets

  bucket = each.value

  tags = {

    Environment = each.key

  }

}

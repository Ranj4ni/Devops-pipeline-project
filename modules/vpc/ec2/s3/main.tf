resource "aws_s3_bucket" "this" {
  bucket = "${var.project_name}-bucket-${random_id.rand.hex}"

  tags = {
    Name = "${var.project_name}-s3"
  }
}

resource "random_id" "rand" {
  byte_length = 4
}


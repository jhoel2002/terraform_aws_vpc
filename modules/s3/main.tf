resource "aws_s3_bucket" "acme_bucket" {
  bucket = "${var.common_tags["Project"]}-bucket-${var.common_tags["Environment"]}"

  tags = merge(var.common_tags, {
    Name = "${var.common_tags["Project"]}-bucket-${var.common_tags["Environment"]}"
  })
}
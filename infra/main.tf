data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "app_assets" {
  bucket = "cicd-lab-assets-${data.aws_caller_identity.current.account_id}"
}

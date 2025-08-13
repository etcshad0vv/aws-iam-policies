# main.tf
# This file contains the core logic for creating the IAM policy.

# Data source to generate the IAM policy document
# This allows for a more readable and dynamic policy creation.
data "aws_iam_policy_document" "s3_access_policy_document" {
  statement {
    # Define the actions allowed (e.g., read-only access)
    actions = var.s3_policy_actions

    # Define the resource(s) the policy applies to.
    # The wildcard "*" grants access to all S3 buckets.
    resources = [
      "*",
    ]

    # The effect of the policy (Allow or Deny)
    effect = "Allow"
  }
}

# Resource to create the IAM policy using the document defined above
resource "aws_iam_policy" "s3_access_policy" {
  name        = var.policy_name
  description = "IAM policy with access to all S3 buckets"
  policy      = data.aws_iam_policy_document.s3_access_policy_document.json
}
# outputs.tf
# This file defines the outputs of the module.

# The ARN of the created IAM policy
output "policy_arn" {
  description = "The ARN of the IAM policy created by the module."
  value       = aws_iam_policy.s3_access_policy.arn
}

# The ID of the created IAM policy
output "policy_id" {
  description = "The ID of the IAM policy created by the module."
  value       = aws_iam_policy.s3_access_policy.id
}

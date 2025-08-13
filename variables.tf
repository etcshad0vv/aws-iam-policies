# variables.tf
# This file defines the input variables for the module.

# Name of the IAM policy
variable "policy_name" {
  description = "The name of the IAM policy to be created."
  type        = string
}

# List of actions the policy will allow
variable "s3_policy_actions" {
  description = "A list of read-only IAM actions to be allowed on S3 buckets."
  type        = list(string)
  default = [
    "s3:ListAllMyBuckets",
    "s3:GetBucketLocation",
    "s3:GetObject"
  ]
}
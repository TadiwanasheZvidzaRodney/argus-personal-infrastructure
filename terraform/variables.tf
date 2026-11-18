variable "aws_profile" {
  type        = string
  description = "Explicit personal AWS CLI profile; do not use an organization profile."
  validation {
    condition     = length(trimspace(var.aws_profile)) > 0
    error_message = "An explicit personal profile is required."
  }
}

variable "expected_account_id" {
  type        = string
  description = "Personal account identity that the provider must match."
  validation {
    condition     = can(regex("^[0-9]{12}$", var.expected_account_id))
    error_message = "Specify your 12-digit personal AWS account ID."
  }
}

variable "aws_region" {
  type    = string
  default = "us-west-2"
}

variable "create_bucket" {
  type        = bool
  default     = false
  description = "Explicit opt-in to NEW resources. Disabled: nothing is provisioned."
}

variable "bucket_name" {
  type        = string
  default     = null
  nullable    = true
  description = "Globally unique name for a new bucket; never an existing bucket to adopt."
}

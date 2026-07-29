resource "aws_ebs_encryption_by_default" "enabled" {
  enabled = true
}

resource "aws_s3_account_public_access_block" "block_all" {
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_iam_account_password_policy" "strict" {
  minimum_password_length        = 24
  require_lowercase_characters   = true
  require_numbers                = true
  require_uppercase_characters   = true
  require_symbols                = true
  allow_users_to_change_password = true
  password_reuse_prevention      = 24
  max_password_age               = 90
}

# REMOVED 2026-07-29 — was:
#
#   # [MIGRATED FROM BOOTSTRAP]
#   resource "aws_default_vpc" "default" {
#     force_destroy = true
#   }
#
# Two problems, which together were enough to stop this module being consumed
# at all. It had ZERO consumers from the day it was written until 2026-07-29,
# while the account-level S3 public access block it correctly declares above was
# missing from all seven accounts in the estate.
#
#  1. aws_default_vpc doesn't create anything — it ADOPTS the account's existing
#     default VPC into Terraform state. Every consumer of this module would
#     silently take ownership of a VPC it never asked for.
#  2. force_destroy = true then arms that adoption: a `terraform destroy`, or
#     simply removing the module call, deletes the default VPC and its subnets,
#     internet gateway and route tables along with it. In a module whose entire
#     stated purpose is "security baseline", that is a destructive side effect
#     nobody reading the module name would expect.
#
# Default VPCs are free and harmless. There is no upside here to trade against
# that risk. If a future workload genuinely needs the default VPC managed, do it
# deliberately in that workload's own Terraform where the blast radius is
# visible — not in a baseline module fanned out across every account.
#
# The three resources above are all free and all genuinely wanted; they are now
# implemented directly in aws-terraform-platform-aws-baselines'
# terraform/security-baseline (per-member-account) and
# aws-terraform-platform-aws-org's security.tf (management account), rather than
# by sourcing this module cross-repo. This module is kept as a reference
# implementation; check whether it has real consumers before extending it.

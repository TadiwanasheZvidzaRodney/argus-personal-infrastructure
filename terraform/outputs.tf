output "managed_bucket_arn" {
  description = "Null until new bucket creation is explicitly enabled and applied."
  value       = try(aws_s3_bucket.workload[0].arn, null)
}

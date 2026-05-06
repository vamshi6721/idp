output "public_ip" {
  value = aws_instance.idp_ec2.public_ip
}

output "instance_id" {
  value = aws_instance.idp_ec2.id
}

output "bucket_name" {
  value = aws_s3_bucket.idp_bucket.bucket
}
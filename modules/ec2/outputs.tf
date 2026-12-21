output "instance_id" {
  value = aws_instance.web.id
}

output "public_ip" {
  value = aws_instance.web.public_ip
}

output "ami_id" {
  value = data.aws_ami.amazon_linux.id
}

resource "aws_iam_role" "idurar_ec2" {
  name = "idurar-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  tags = {
    Project = "idurar"
  }
}

resource "aws_iam_instance_profile" "idurar" {
  name = "idurar-ec2-profile"
  role = aws_iam_role.idurar_ec2.name
}

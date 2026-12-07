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

resource "aws_iam_role" "github_actions" {
  name = "github-actions-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Federated = "arn:aws:iam::311937350493:oidc-provider/token.actions.githubusercontent.com"
      }
      Action = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
          "token.actions.githubusercontent.com:sub" = "repo:krumil76@148176993/idurar-erp-crm@1483098815:ref:refs/heads/master"
        }
      }
    }]
  })

  tags = {
    Project   = "idurar"
    ManagedBy = "Terraform"
    Purpose   = "GitHub Actions deployment"
  }
}

resource "aws_iam_role_policy" "github_actions_ssm" {
  name = "github-actions-ssm-deploy"
  role = aws_iam_role.github_actions.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ssm:SendCommand"
        ]
        Resource = [
          "arn:aws:ec2:us-east-2:311937350493:instance/i-032f8c5464faa75e6",
          "arn:aws:ssm:us-east-2::document/AWS-RunShellScript"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "ssm:GetCommandInvocation",
          "ssm:ListCommandInvocations",
          "ssm:ListCommands",
          "ssm:DescribeInstanceInformation"
        ]
        Resource = "*"
      }
    ]
  })
}

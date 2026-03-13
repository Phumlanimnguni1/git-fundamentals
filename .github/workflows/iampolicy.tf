resource "aws_iam_policy" "GitHubActionsCICDAssumeRolePolicies" {
  name        = "GitHubActionsCICDAssumeRolePolicies"
  description = "GitHub Actions CICD allowed AWS actions."
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action = [
          "s3:ListAllMyBuckets",
        ],
        Effect   = "Allow",
        Resource = "*",
      },
    ],
  })
}
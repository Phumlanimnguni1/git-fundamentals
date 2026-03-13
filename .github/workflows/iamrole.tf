resource "aws_iam_role" "GitHubActionsCICDAssumeRole" {
  name = "GitHubActionsCICDAssumeRole"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRoleWithWebIdentity"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Federated = "${aws_iam_openid_connect_provider.github_oidc_provider.arn}"
        }
        Condition = {
          StringEquals = {
            "${element(split("oidc-provider/", "${aws_iam_openid_connect_provider.github_oidc_provider.arn}"), 1)}:aud" : "sts.amazonaws.com",
            "${element(split("oidc-provider/", "${aws_iam_openid_connect_provider.github_oidc_provider.arn}"), 1)}:sub" : [
              "repo:phumlanimnguni1/git-fundamentals:ref:refs/heads/main"
            ]
          }
        }
      },
    ]
  })
}
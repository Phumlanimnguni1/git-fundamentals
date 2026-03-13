resource "aws_iam_policy_attachment" "GitHubActionsCICDAssumeRoleAttachment" {
  name       = "GitHubActionsCICDAssumeRoleAttachment"
  roles      = [aws_iam_role.GitHubActionsCICDAssumeRole.name]
  policy_arn = aws_iam_policy.GitHubActionsCICDAssumeRolePolicies.arn
}

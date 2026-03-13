output "github_actions_ci_cd_assume_role" {
  value = aws_iam_role.GitHubActionsCICDAssumeRole.arn
}
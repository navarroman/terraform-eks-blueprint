output "alb_controller_role_arn" {
  value = aws_iam_role.alb_controller.arn
}

output "ebs_csi_role_arn" {
  value = aws_iam_role.ebs_csi.arn
}

output "cloudwatch_agent_role_arn" {
  value = try(aws_iam_role.cloudwatch_agent[0].arn, null)
}

output "fluentbit_role_arn" {
  value = try(aws_iam_role.fluentbit[0].arn, null)
}
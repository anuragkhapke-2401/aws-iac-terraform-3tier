output "alb_dns_name" {
  description = "DNS name of the ALB"
  value       = aws_lb.app_alb.dns_name
}
output "alb_arn" {
  description = "ARN of the ALB"
  value       = aws_lb.app_alb.arn
}
output "alb_zone_id" {
  description = "Zone ID of the ALB"
  value       = aws_lb.app_alb.zone_id
}
output "target_group_arn" {
  value = aws_lb_target_group.alb_tg.arn
  description = "ARN of the ALB target group"
}

output "target_group_name" {
  description = "Name of the ALB target group"
  value       = aws_lb_target_group.alb_tg.name
}

output "listener_arn" {
  description = "ARN of the ALB listener"
  value       = aws_lb_listener.alb_listener.arn
}

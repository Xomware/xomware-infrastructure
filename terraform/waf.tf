#**********************
# Shared WAF (via reusable module)
# Shared across all Xomware apps
# ARN is exported via SSM for child repos to consume
#**********************

# Shared CloudFront WAF (protects all app CloudFront distributions)
module "waf_cloudfront" {
  source = "git::https://github.com/Xomware/waf.git?ref=v2.0.0"

  app_name = "${var.app_name}-cloudfront"
  scope    = "CLOUDFRONT"
  tags     = local.standard_tags
}

#**********************
# SSM Parameters (for child repos to consume)
#**********************

resource "aws_ssm_parameter" "shared_cloudfront_waf_arn" {
  name  = "/xomware/shared/cloudfront-waf-acl-arn"
  type  = "String"
  value = module.waf_cloudfront.web_acl_arn
}

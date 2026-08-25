resource "aws_cloudfront_distribution" "cloudfront" {

  enabled         = true
  is_ipv6_enabled = true

  # ==============================
  # ORIGIN = ALB
  # ==============================

  origin {
    domain_name = aws_lb.load_balancer.dns_name
    origin_id   = "alb-origin"

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "http-only"

      origin_ssl_protocols = [
        "TLSv1.2"
      ]
    }
  }


  # ==============================
  # COMPORTEMENT PAR DEFAUT
  # ==============================

  default_cache_behavior {

    target_origin_id = "alb-origin"

    allowed_methods = [
      "GET",
      "HEAD",
      "OPTIONS",
      "PUT",
      "POST",
      "PATCH",
      "DELETE"
    ]

    cached_methods = [
      "GET",
      "HEAD"
    ]

    viewer_protocol_policy = "redirect-to-https"

    forwarded_values {
      query_string = true

      cookies {
        forward = "all"
      }
    }
  }


  # ==============================
  # RESTRICTIONS
  # ==============================

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }



  viewer_certificate {
    cloudfront_default_certificate = true
  }


  tags = {
    Name = "devops-cloudfront"
    ENV  = "DEV"
  }
}
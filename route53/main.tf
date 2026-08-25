resource "aws_route53_zone" "zoneroute53" {
  name = "domain.com"
  tags = {
    Name ="monsite_zone"
    ENV ="dev"
  }
}


resource "aws_route53_record" "recordroute53" {
  zone_id = aws_route53_zone.zoneroute53.id
  name = "www.domain.com"
  type = "A"
  alias {
    name = aw
  }
}
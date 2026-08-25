resource "aws_ecr_repository" "repository" {
    name = "devops-app"
    tags = {
      Name ="repository"
      ENV = "DEV"
      
    }
}
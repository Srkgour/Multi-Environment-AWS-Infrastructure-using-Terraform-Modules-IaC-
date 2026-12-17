module "dev-infra" {
  source         = "./infra-app"
  env            = "dev"
  bucket_name    = "infra-app-bucket"
  instance_count = 1
  aws_ec2_instance = "t3.micro"
  ec2_ami_id     = "ami-0bea84de378110048"
  hash_key       = "studentID"


}
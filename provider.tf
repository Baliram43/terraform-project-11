terraform{
 required_providers{
  aws={
   source="hashicorp/aws"
   version="~>6.28.0"
  }
 }
 required_version = "~>v1.15.0"
}

#terraform-secrets
provider "vault"{
 address = "http://65.0.182.95:8200"
 token="hvs.yprUG1Pgb2qwZVTEhqnjcrYs"   #in realtime we have secret-path

}

resource "aws_vpc" "my-vpc-LC"{
 cidr_block = "10.0.0.0/16"
 tags={
  Name="vpc-lifecycle"
 }
 lifecycle{
  # create_before_destroy = true
  # prevent_destroy = true
  ignore_changes = [ tags, cidr_block ]

 }
}
#tarrascan
#TFLint
#Terraformcloud
#precondition
#triggering 

#terraform-secrets
resource "vault_kv_secret_v2" "mykeys"{
 mount="secret"
 name="ssh-keys"
 data_json=jsonencode({
  privatekey=file(pathexpand("~/.ssh/id_ed25519"))
  publickey=file(pathexpand("~/.ssh/id_ed25519.pub"))

 })
}


# #import-maual-creted to state file terraform import aws_inatsnce.myweb2 1-089u430530203 it shows under mode: managed, deleted when re apply as it is not defined in desired full-info
# resource "aws_instance" "myweb2"{
 
# }

data "aws_vpc" "mymaualvpc" { #it will mode:data when we re aplly it will not get deleted as it is defined in desired state
 default = true
  
}


appname              = "stest"
location             = "eastus2"
environment          = "nonprod"
function             = "compute"
index                = "01"
resource_group_name  = "azu-rg-stest-eus2-nonprod-01"
subnet_id            = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Network/virtualNetworks/azu-vnet-stest-eus2-nonprod-01/subnets/azu-snet-stest-eus2-nonprod-01"
admin_ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIExampleReplaceWithYourPublicKey nonprod@example.com"

tags = {
  cost_center = "cc-1001"
}

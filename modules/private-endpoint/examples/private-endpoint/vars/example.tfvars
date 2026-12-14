appname                        = "stest"
location                       = "eastus2"
environment                    = "nonprod"
function                       = "networking"
index                          = "01"
resource_group_id              = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01"
subnet_id                      = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Network/virtualNetworks/azu-vnet-stest-eus2-nonprod-01/subnets/azu-snet-stest-eus2-nonprod-02"
private_connection_resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Storage/storageAccounts/azuststesteus2nonprod01"
subresource_names              = ["blob"]

tags = {
  cost_center = "cc-1001"
}

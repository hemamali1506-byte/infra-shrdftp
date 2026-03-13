resource "azurerm_resource_group" "rg" {
  name     = replace(local.base_name, "__type__", "rg")
  location = module.region.Primary.Location
  tags     = module.tagging.Tags
}

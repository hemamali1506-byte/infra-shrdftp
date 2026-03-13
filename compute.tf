resource "azurerm_windows_virtual_machine" "vm" {
  name                = replace(replace(local.role_name, "__type__", "vm"), "__role__", var.Virtual_Machine.Role)
  computer_name       = replace(local.host_role, "__role__", var.Virtual_Machine.Role)
  location            = module.region.Primary.Location
  resource_group_name = azurerm_resource_group.rg.name
  admin_username      = random_pet.vm-username.id
  admin_password      = random_password.vm-pwd.result
  size                = var.Virtual_Machine.Size
  zone                = var.Virtual_Machine.Zone
  tags                = local.tags
  patch_mode           = "AutomaticByPlatform"
  bypass_platform_safety_checks_on_user_schedule_enabled = true

  network_interface_ids = [
    azurerm_network_interface.nic.id
  ]

  os_disk {
    caching              = var.Virtual_Machine.Disk.Caching
    storage_account_type = var.Virtual_Machine.Disk.Type
    disk_size_gb         = var.Virtual_Machine.Disk.Size
  }

  boot_diagnostics {
    storage_account_uri = data.azurerm_storage_account.lz["Primary"].primary_blob_endpoint
  }

  identity {
    type = "SystemAssigned"
  }

  source_image_reference {
    publisher = var.Virtual_Machine.Image.Publisher
    offer     = var.Virtual_Machine.Image.Offer
    sku       = var.Virtual_Machine.Image.Sku
    version   = var.Virtual_Machine.Image.Version
  }
}
resource "random_pet" "vm-username" {}

resource "azurerm_virtual_machine_extension" "domain-join" {
  name                 = "Domain-Join"
  virtual_machine_id   = azurerm_windows_virtual_machine.vm.id
  publisher            = "Microsoft.Compute"
  type                 = "JsonADDomainExtension"
  type_handler_version = "1.0"
  tags                 = local.tags

  settings = jsonencode({
    Name    = "wren.co.uk"
    OUPath  = "OU=Azure,OU=Servers,OU=Brit,DC=wren,DC=co,DC=uk"
    User    = data.azurerm_key_vault_secret.dj-user.value
    Restart = true
    Options = 3
  })

  protected_settings = jsonencode({
    Password = data.azurerm_key_vault_secret.dj-pass.value
  })
}
resource "azurerm_virtual_machine_extension" "vm-fw-la" {
  name                 = "AddLocalAdmin_DisableFirewall"
  virtual_machine_id   = azurerm_windows_virtual_machine.vm.id
  publisher            = "Microsoft.Compute"
  type                 = "CustomScriptExtension"
  type_handler_version = "1.8"
  tags                 = local.tags

  settings = jsonencode({
    commandToExecute = "powershell -Command \"net localgroup administrators /add 'SEC-AzureCloud_Ops@wren.co.uk'; netsh advfirewall set allprofiles state off; exit 0\""
  })
}

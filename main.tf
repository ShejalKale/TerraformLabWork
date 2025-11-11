resource "azurerm_resource_group" "rg" {
  name     = "rg-static-site"
  location = "Central India"
  tags = {
    Environment = "Dev"
    Owner       = "Shejal"
    CostCenter  = "WebApp"
  }
}

resource "azurerm_storage_account" "storage" {
  name                     = "staticwebstorage18557"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  tags                     = azurerm_resource_group.rg.tags
}

resource "azurerm_storage_account_static_website" "static_site" {
  storage_account_id = azurerm_storage_account.storage.id
  index_document      = "index.html"
  error_404_document  = "404.html"
}
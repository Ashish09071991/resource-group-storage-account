resource "azurerm_resource_group" "rg23" {
  for_each = var.infra
  name     = each.value.rg_name
  location = each.value.location
}
resource "azurerm_storage_account" "sa" {
  for_each = var.infra

  name                     = each.value.storage_account_name
  resource_group_name      = azurerm_resource_group.rg23[each.key].name
  location                 = azurerm_resource_group.rg23[each.key].location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.replication_type
}

resource "azurerm_storage_container" "container" {
  for_each = var.infra
  name                  = each.value.container_name
  storage_account_name  = azurerm_storage_account.sa[each.key].name
  container_access_type = each.value.container_access_type
}

resource "azurerm_mysql_flexible_server_active_directory_administrator" "mysql_flexible_server_active_directory_administrators" {
  for_each = var.mysql_flexible_server_active_directory_administrators

  identity_id = each.value.identity_id
  login       = each.value.login
  object_id   = each.value.object_id
  server_id   = each.value.server_id
  tenant_id   = each.value.tenant_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}


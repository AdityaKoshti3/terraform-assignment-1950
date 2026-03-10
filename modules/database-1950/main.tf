resource "azurerm_postgresql_flexible_server" "postgresql" {
  name                = "1950-postgresql-flex"
  location            = "canadacentral"
  resource_group_name = var.resource_group_name

  administrator_login    = "pgadmin"
  administrator_password = "Password1234!"

  sku_name   = "B_Standard_B1ms"
  version    = "13"
  storage_mb = 32768

  zone = "1"

  tags = var.tags
}
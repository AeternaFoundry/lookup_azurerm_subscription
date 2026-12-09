data "azurerm_subscription" "subscription_lookup" {
  for_each = var.subscription_lookup

  subscription_id = each.value.subscription_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}


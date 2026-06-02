infra = {
  app1 = {
    rg_name               = "rg-devm"
    location              = "Central India"
    storage_account_name  = "devstorage15"
    account_tier          = "Standard"
    replication_type      = "LRS"
    container_name        = "container-dev"
    container_access_type = "private"
  }

  app2 = {
    rg_name               = "rg-ptuesd"
    location              = "East US"
    storage_account_name  = "prodstorage15"
    account_tier          = "Standard"
    replication_type      = "GRS"
    container_name        = "container-prod"
    container_access_type = "private"
  }
}

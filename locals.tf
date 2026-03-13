locals {
  role_count_name = "__type__-${var.Application_Name}-__role__-${var.Environment_Code}-__count__"
  base_name       = replace(local.count_name, "__count__", "01")
  count_name      = replace(local.role_count_name, "__role__", "")

  region = var.Deploy_Secondary ? module.region : {
    for k, v in module.region : k => v
    if k == "Primary"
  }
}

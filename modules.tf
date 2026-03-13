module "region" {
  source = "git::https://dev.azure.com/britgroupservi.............."

  Region = var.Location.Region
}

module "tagging" {
  source = "git::https://dev.azure.com/britgroupser..............."

  Business_Unit        = var.Business_Unit
  Product_Owner        = var.Product_Owner
  Support_Team_Name    = var.Support_Team_Name
  Support_Contact      = var.Support_Contact
  Project_Code         = var.Project_Code
  Project_End_Date     = var.Project_End_Date
  Service_Name         = var.Service_Name
  Service_App          = var.Service_App
  Service_Description  = var.Service_Description
  Repo                 = var.Repo
}
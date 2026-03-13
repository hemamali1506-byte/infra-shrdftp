variable "Repo" {
  description = "Name of the repo that this configuration is maintained in."
  sensitive   = false
  type        = string
}

variable "Environment_Code" {
  description = "The environment code for the configuration"
  sensitive   = false
  type        = string
}

variable "Uac_Client_Id" {
  description = "Client ID of the SPN with RBAC access."
  sensitive   = false
  type        = string
}

variable "Uac_Client_Secret" {
  description = "Client secret of the SPN with RBAC access."
  sensitive   = true
  type        = string
}

variable "Aad_Client_Id" {
  description = "Client ID of the SPN with Azure AD access."
  sensitive   = false
  type        = string
}

variable "Aad_Client_Secret" {
  description = "Client secret of the SPN with Azure AD access."
  sensitive   = true
  type        = string
}

variable "Location" {
  description = "Details on the location for the resources to be deployed. Region is the primary location in Azure."
  sensitive   = false

type = object({
  Region = string
})

default = {
  Region = "UK South"
}

}

variable "Application_Name" {
  description = "Name of the application being deployed. Should be lower case and 2-7 characters long."
  sensitive   = false
  type        = string

  validation {
    condition     = length(var.Application_Name) >= 2 && length(var.Application_Name) <= 7
    error_message = "Application Name should be between 2 and 7 characters long."
  }

  validation {
    condition     = lower(var.Application_Name) == var.Application_Name
    error_message = "Application Name should be in lower case."
  }
}

variable "Deploy_Secondary" {
  description = "Deploy resources to both Primary and Secondary region if set to true, deploy resources to only Primary region if set to false."
  type        = bool
  default     = false
}

## Tagging Variables
variable "Business_Unit" {
  type        = string
  description = "A tag relating to the Business Unit that the resource relates to."
}

variable "Product_Owner" {
  type        = string
  description = "A tag relating to the Product Owner that the resource relates to."
}

variable "Support_Team_Name" {
  type        = string
  description = "A tag relating to the support team name that the resource relates to."
}

variable "Support_Contact" {
  type        = string
  description = "A tag relating to the contact infomration of the support team that the resource relates to."

  validation {
    condition     = length(regexall("^.*@.+\\..+$", var.Support_Contact)) > 0
    error_message = "Support contact should be a valid email address."
  }
}

variable "Project_Code" {
  type        = string
  description = "A tag relating to the Project code that the resource relates to."

  validation {
    condition     = length(regex("[A-Z][0-9]{2}", var.Project_Code)) > 0
    error_message = "Project codes should be a single capital letter followed by a two-digit number, e.g. X86."
  }
}

variable "Project_End_Date" {
  type        = string
  description = "A tag relating to the project end date that the resource relates to."

  validation {
    condition     = length(regexall("202[0-9]-0[1-9]-[0-2][0-9]|202[0-9]-0[1-9]-3[0-1]|202[0-9]-1[0-2]-[0-2][0-9]|202[0-9]-1[0-2]-3[0-1]", var.Project_End_Date)) > 0
    error_message = "Project end dates must be given in the format 'YYYY-MM-DD', with leading 0s included."
  }
}

variable "Service_Name" {
  type = string
  description = "A tag relating to the name of the services that the resources relates to"
}

variable "Service_App" {
  type = string
}

variable "Service_Description" {
  type = string
}






variable "Product Owner" {
  type        = string
  description = "A tag relating to the Product Owner that the resource relates to."
}

variable "Support Team Name" {
  type        = string
  description = "A tag relating to the support team name that the resource relates to."
}

variable "Support_Contact" {
  type        = string
  description = "A tag relating to the contact infomration of the support team that the resource relates to."

  validation {
    condition     = length(regexall(".*@.+\\..+$", var.Support_Contact)) > 0
    error_message = "Support contact should be a valid email address."
  }
}

variable "Project_Code" {
  type        = string
  description = "A tag relating to the Project code that the resource relates to."

  validation {
    condition     = length(regex("[A-Z][0-9]{2}", var.Project_Code)) > 0
    error_message = "Project codes should be a single capital letter followed by a two-digit number, e.g. X86."
  }
}

variable "Project_End_Date" {
  type        = string
  description = "A tag relating to the project end date that the resource relates to."

  validation {
    condition = length(regexall("202[0-9]-0[1-9]-[0-2][0-9]|202[0-9]-0[1-9]-3[0-1]|202[0-9]-1[0-2]-[0-2][0-9]|202[0-9]-1[0-2]-3[0-1]", var.Project_End_Date)) > 0
    error_message = "Project end dates must be given in the format 'YYYY-MM-DD', with leading 0s included."
  }
}

variable "Service_Name" {
  type = string
}
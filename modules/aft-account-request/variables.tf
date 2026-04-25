variable "control_tower_parameters" {
  description = "Control Tower account factory parameters"
  type = object({
    AccountEmail              = string
    AccountName               = string
    ManagedOrganizationalUnit = string
    SSOUserEmail              = string
    SSOUserFirstName          = string
    SSOUserLastName           = string
  })
}

variable "account_tags" {
  description = "Tags applied to the account"
  type        = map(string)
  default     = {}
}

variable "change_management_parameters" {
  description = "Change management audit fields"
  type = object({
    change_requested_by = string
    change_reason       = string
  })
}

variable "custom_fields" {
  description = "Custom fields passed through to AFT customization pipelines"
  type        = map(string)
  default     = {}
}

variable "account_customizations_name" {
  description = "Name of the customization to apply from aft-account-customizations repo"
  type        = string
  default     = ""
}

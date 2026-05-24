# variable.tf

variable "rg_name1" {
  default     = "mini"
  type        = string
  description = "mini ka rg"
}

variable "rg_name2" {
  default     = "max"
  type        = string
  description = "max ka rg"
}

variable "rg_name3" {
  default     = "mid"
  type        = string
  description = "mid ka rg"
}

variable "rg_location1" {
  default     = "westeurope"
  type        = string
  description = "mini ka location"
}

variable "rg_location2" {
  default     = "eastus"
  type        = string
  description = "max ka location"
}

variable "rg_location3" {
  default     = "westus"
  type        = string
  description = "mid ka location"
}
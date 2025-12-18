# variable "Rnic" {
#       type = map(object(
#         {
#         name                = string
#       location            = string
#       resource_group_name = string 
#       ip_configurations   =map(object({
#          subnet_id = string
#          private_ip_address_allocation= string
#       }))}))
#       }
    
# variable "Rvm" {
#       type = map(object(
#         {
#         name                = string
#         resource_group_name = string
#         location            = string
#         size                = string
#         admin_username      = string
#       }))
#       }


variable "rvm" {
  type = map(object(
    {
      nic_name               = string
      location               = string
      rg_name                = string
      vnet_name              = string
      subnet_name            = string
      pip_name               = string
      vm_name                = string
      size                   = string
      admin_username         = string
      admin_password         = string
      source_image_reference = map(string)
    }
  ))
}
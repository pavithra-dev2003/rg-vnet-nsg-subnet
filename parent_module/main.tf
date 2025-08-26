module "rg" {
    source = "../child_module/resource"
    rg_name = "pavithra24"
    rg_location = "East us"  
}
module "vnet" {
    depends_on = [ module.rg ]
    source = "../child_module/vnet"
    network_name = "pavithra_vent"
    rg_name = "pavithra24"
    rg_location = "East us"  
    virtual_address = ["10.0.0.0/16"]
  
}
module "subnet" {
    depends_on = [ module.vnet ]
    source = "../child_module/subnet"
    network_name = "pavithra_vent"
     rg_name = "pavithra24"
     subnet_adddress = ["10.0.0.1/24"]
     subnet_name = "pavithra-subnet"  
}
module "nsg" {
    source = "../child_module/nsg"
      rg_name = "pavithra24"
    rg_location = "East us" 
    nsg-name = "pavithra-nsg"    

}
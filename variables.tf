variable "az_region_abbr_map" {
  type        = map(string)
  description = "Map of Azure region display names to their official short abbreviations for naming resources"
  default = {
    # Americas - Public GA
    "East US"              = "eus"
    "East US 2"            = "eus2"
    "Central US"           = "cus"
    "North Central US"     = "ncus"
    "South Central US"     = "scus"
    "West Central US"      = "wcus"
    "West US"              = "wus"
    "West US 2"            = "wus2"
    "West US 3"            = "wus3"
    "Canada Central"       = "cac"
    "Canada East"          = "cae"
    "Brazil South"         = "brs"
    "Brazil Southeast"     = "brse"
    "Mexico Central"       = "mxc"
    "Chile Central"        = "clc"
    
    # Europe - Public GA
    "North Europe"         = "neu"
    "West Europe"          = "weu"
    "UK South"             = "uks"
    "UK West"              = "ukw"
    "France Central"       = "frc"
    "France South"         = "frs"
    "Germany West Central" = "gwc"
    "Germany North"        = "gn"
    "Switzerland North"    = "szn"
    "Switzerland West"     = "szw"
    "Norway East"          = "noe"
    "Norway West"          = "now"
    "Sweden Central"       = "sdc"
    "Sweden South"         = "sds"
    "Italy North"          = "itn"
    "Poland Central"       = "plc"
    "Spain Central"        = "spc"
    "Austria East"         = "ate"
    "Belgium Central"      = "bec"
    "Denmark East"         = "dke"
    
    # Asia Pacific - Public GA
    "East Asia"            = "ea"
    "Southeast Asia"       = "sea"
    "Southeast Asia 3"     = "sea3"
    "Malaysia West"        = "myw"
    "Japan East"           = "jpe"
    "Japan West"           = "jpw"
    "Korea Central"        = "krc"
    "Korea South"          = "krs"
    "Central India"        = "cin"
    "South India"          = "sin"
    "West India"           = "win"
    "India South Central"  = "scin"
    "Jio India West"       = "jiw"
    "Jio India Central"    = "jic"
    "Australia East"       = "aue"
    "Australia Southeast"  = "ause"
    "Australia Central"    = "auc"
    "Australia Central 2"  = "auc2"
    "New Zealand North"    = "nzn"
    "Taiwan North"         = "twn"
    "Taiwan Northwest"     = "twnw"
    "Indonesia Central"    = "idc"
    
    # Middle East & Africa - Public GA
    "UAE North"            = "uaen"
    "UAE Central"          = "uaec"
    "Qatar Central"        = "qac"
    "Saudi Arabia East"    = "sae"
    "Israel Central"       = "ilc"
    "South Africa North"   = "san"
    "South Africa West"    = "saw"
    
    # EUAP/Preview Regions
    "Central US EUAP"      = "ceuap"
    "East US 2 EUAP"       = "eus2euap"
    
    # Azure Government - USGov Cloud (Official naming)
    "US Gov Virginia"      = "usgv"
    "US Gov Arizona"       = "usga"
    "US Gov Texas"         = "usgt"
    "US Gov Iowa"          = "usgi"
    "US Gov Non-Regional"  = "usgnr"
    
    # Azure Government - DoD IL5 Cloud
    "US DoD Central"       = "udc"
    "US DoD East"          = "ude"
    
    # Azure China - 21Vianet Operated (Sovereign Cloud)
    "China East"           = "cne"
    "China East 2"         = "cne2"
    "China East 3"         = "cne3"
    "China North"          = "cnn"
    "China North 2"        = "cnn2"
    "China North 3"        = "cnn3"
  }
}

locals {
  az_region_abbr_map_normalized = {
    for region_name, abbreviation in var.az_region_abbr_map :
    lower(replace(region_name, " ", "")) => abbreviation
  }

  # Backward compatibility aliases
  az_region_abbr_map_aliases = {
    # Legacy USGov naming (without space)
    "USGov Arizona"      = var.az_region_abbr_map["US Gov Arizona"]
    "USGov Iowa"         = var.az_region_abbr_map["US Gov Iowa"]
    "USGov Texas"        = var.az_region_abbr_map["US Gov Texas"]
    "USGov Virginia"     = var.az_region_abbr_map["US Gov Virginia"]
    # Legacy USDoD naming (without space)
    "USDoD Central"      = var.az_region_abbr_map["US DoD Central"]
    "USDoD East"         = var.az_region_abbr_map["US DoD East"]
    # Legacy India South Central naming
    "South Central India" = var.az_region_abbr_map["India South Central"]
    # Legacy Southeast US naming (removed from official list)
    "Southeast US"       = "seus"
    # Legacy Malaysia naming
    "Malaysia South"     = "mys"
  }

  az_region_abbr_lookup_map = merge(
    var.az_region_abbr_map,
    local.az_region_abbr_map_aliases,
    local.az_region_abbr_map_normalized,
  )
}

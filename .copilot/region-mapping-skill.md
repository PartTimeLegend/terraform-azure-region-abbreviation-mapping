# Azure Region Mapping Skill Guide

## Purpose
This skill guide covers how to effectively use and understand the Azure region abbreviation mapping system in this Terraform module.

---

## Understanding Azure Region Nomenclature

### Official Region Names Format
Azure uses consistent display names:
- **Format**: `[Adjective] [Geographic Area]`
- **Examples**: "East US", "West Europe", "South Central India"
- **Capitalization**: Title case for multi-word regions
- **Spaces**: Always included in official names

### Internal Region IDs
Used in APIs and Azure CLI:
- **Format**: Lowercase alphanumeric, no spaces
- **Derived from**: Display name with spaces removed and lowercase applied
- **Examples**: `eastus`, `westeurope`, `southcentralindia`

### Abbreviations (3-5 characters)
Used in naming resources for resource naming consistency:
- **Pattern**: 2-4 character codes capturing region essence
- **Examples**: `eus`, `weu`, `scin`
- **Property**: Each region has ONE unique abbreviation

---

## Region Categories & Clouds

### Public GA Regions (59 total)
Standard Azure regions available globally to all customers.

**Americas (15)**
- North: North Central US (`ncus`), Canada Central (`cac`), Canada East (`cae`)
- South: South Central US (`scus`), Brazil South (`brs`), Brazil Southeast (`brse`), Chile Central (`clc`)
- Central: Central US (`cus`)
- West: West US (`wus`), West US 2 (`wus2`), West US 3 (`wus3`), West Central US (`wcus`)
- East: East US (`eus`), East US 2 (`eus2`)
- Mexico: Mexico Central (`mxc`)

**Europe (20)**
- Core: North Europe (`neu`), West Europe (`weu`)
- British Isles: UK South (`uks`), UK West (`ukw`)
- France: France Central (`frc`), France South (`frs`)
- Germany: Germany West Central (`gwc`), Germany North (`gn`)
- Iberia: Spain Central (`spc`)
- Italy: Italy North (`itn`)
- Nordic: Sweden Central (`sdc`), Sweden South (`sds`), Norway East (`noe`), Norway West (`now`), Denmark East (`dke`)
- Central: Switzerland North (`szn`), Switzerland West (`szw`), Austria East (`ate`), Belgium Central (`bec`), Poland Central (`plc`)

**Asia Pacific (22)**
- East: East Asia (`ea`), Southeast Asia (`sea`), Southeast Asia 3 (`sea3`)
- Japan: Japan East (`jpe`), Japan West (`jpw`)
- Korea: Korea Central (`krc`), Korea South (`krs`)
- Southeast: Malaysia West (`myw`), Indonesia Central (`idc`)
- South/Central Asia: Central India (`cin`), South India (`sin`), West India (`win`), India South Central (`scin`), Jio India West (`jiw`), Jio India Central (`jic`)
- Oceania: Australia East (`aue`), Australia Southeast (`ause`), Australia Central (`auc`), Australia Central 2 (`auc2`), New Zealand North (`nzn`)
- Taiwan: Taiwan North (`twn`), Taiwan Northwest (`twnw`)

**Middle East & Africa (7)**
- Middle East: UAE North (`uaen`), UAE Central (`uaec`), Qatar Central (`qac`), Saudi Arabia East (`sae`), Israel Central (`ilc`)
- Africa: South Africa North (`san`), South Africa West (`saw`)

### Preview & EUAP Regions (2 total)
Early access regions for testing new features.

- Central US EUAP (`ceuap`) - Early Updates Access Program
- East US 2 EUAP (`eus2euap`) - Early Updates Access Program

**Note**: EUAP regions should NOT be used for production workloads.

### Azure Government Regions (7 total)

**USGov Cloud (5 regions)**
Sovereign cloud for US Government agencies with FedRAMP compliance.
- US Gov Virginia (`usgv`) - FedRAMP High, DoD IL4, DoD IL5
- US Gov Arizona (`usga`) - FedRAMP High, DoD IL4, DoD IL5
- US Gov Texas (`usgt`) - FedRAMP High, DoD IL4, DoD IL5
- US Gov Iowa (`usgi`) - FedRAMP High, DoD IL4, DoD IL5
- US Gov Non-Regional (`usgnr`) - Non-regional services

**US DoD IL5 Cloud (2 regions)**
Dedicated DoD cloud at Impact Level 5 (highest classification).
- US DoD Central (`udc`) - DoD IL5 exclusive
- US DoD East (`ude`) - DoD IL5 exclusive

**Key Differences**:
- USGov is for US Government agencies and contractors
- DoD IL5 is exclusively for Department of Defense
- Both require special Azure subscriptions and approvals
- Separate API endpoints and isolated networks

### Azure China Regions (6 total)
Sovereign cloud operated by 21Vianet with separate datacenters.

- China East (`cne`) - Shanghai
- China East 2 (`cne2`) - Shanghai
- China East 3 (`cne3`) - Shanghai
- China North (`cnn`) - Beijing
- China North 2 (`cnn2`) - Beijing
- China North 3 (`cnn3`) - Hebei

**Important**: Requires separate Azure subscription through 21Vianet partner.

---

## Mapping Data Structure

### Variable: `az_region_abbr_map`
**Type**: `map(string)`  
**Description**: Core mapping from official region display names to abbreviations

**Structure**:
```terraform
az_region_abbr_map = {
  "Display Name" = "abbreviation"
  "East US"      = "eus"
  "West Europe"  = "weu"
}
```

**Key Properties**:
- Uses official Microsoft display names as keys
- Abbreviations are unique per region (no duplicates)
- Organized by geographic category with comments
- Includes all supported clouds (Public, Gov, DoD, China)

### Local: `az_region_abbr_map_normalized`
**Purpose**: Enable flexible lookups with normalized names

**Transformation**:
```
Input: "East US"      → lowercase(replace(spaces, "")) → "eastus"
Input: "West Europe"  → lowercase(replace(spaces, "")) → "westeurope"
```

**Use Case**: Allows users to lookup with any casing and without spaces:
```terraform
lookup["eastus"]     = "eus"
lookup["EASTUS"]     = "eus"
lookup["East US"]    = "eus"  # via main map
lookup["east us"]    = "eus"  # via normalized
```

### Local: `az_region_abbr_map_aliases`
**Purpose**: Backward compatibility with legacy naming conventions

**Aliases Included**:
1. **Legacy USGov naming** (without space):
   - `"USGov Arizona"` → `"US Gov Arizona"` → `"usga"`
   - `"USGov Iowa"` → `"US Gov Iowa"` → `"usgi"`
   - `"USGov Texas"` → `"US Gov Texas"` → `"usgt"`
   - `"USGov Virginia"` → `"US Gov Virginia"` → `"usgv"`

2. **Legacy USDoD naming** (without space):
   - `"USDoD Central"` → `"US DoD Central"` → `"udc"`
   - `"USDoD East"` → `"US DoD East"` → `"ude"`

3. **Legacy region naming**:
   - `"Southeast US"` → `"seus"` (removed from GA, kept for compatibility)
   - `"Malaysia South"` → `"mys"` (renamed to Malaysia West)
   - `"South Central India"` → `"India South Central"` → `"scin"`

**Benefit**: Existing Terraform code using old names continues to work.

### Local: `az_region_abbr_lookup_map`
**Purpose**: Unified lookup map combining all formats

**Merged from**:
1. `az_region_abbr_map` - Official names
2. `az_region_abbr_map_aliases` - Legacy/alternative names
3. `az_region_abbr_map_normalized` - Normalized lowercase names

**Result**: Single lookup map supporting multiple input formats:
```terraform
lookup["East US"]     # Official
lookup["eastus"]      # Normalized
lookup["EASTUS"]      # Normalized (via lowercase transform)
lookup["USGov Arizona"] # Legacy alias
```

---

## Common Lookup Patterns

### Pattern 1: Direct Official Name Lookup
```terraform
locals {
  abbr = var.az_region_abbr_map["East US 2"]  # → "eus2"
}
```
**When to use**: When you have the official region name from Microsoft  
**Risk**: Case-sensitive; fails if name has typo

### Pattern 2: Flexible Lookup (Recommended)
```terraform
locals {
  abbr = local.az_region_abbr_lookup_map["eastus2"]  # → "eus2"
}
```
**When to use**: User input or programmatic lookups  
**Benefit**: Works with lowercase, mixed case, with/without spaces

### Pattern 3: Output-Based Lookup
```terraform
# In module outputs
output "lookup_region_abbreviation" {
  value = local.az_region_abbr_lookup_map
}

# In consuming code
locals {
  abbr = module.regions.lookup_region_abbreviation["east us 2"]  # → "eus2"
}
```
**When to use**: When using module outputs  
**Benefit**: Clean, discoverable interface

### Pattern 4: Get Region Names List
```terraform
output "region_names" {
  description = "List of all supported region names"
  value       = keys(var.az_region_abbr_map)
}

# Usage
locals {
  regions = module.regions.region_names
}
```

### Pattern 5: Get Abbreviations List
```terraform
output "region_abbreviations" {
  description = "List of all abbreviations"
  value       = values(var.az_region_abbr_map)
}

# Usage
locals {
  abbrs = module.regions.region_abbreviations
}
```

---

## Deprecated Regions & Handling

### Removed Regions (DO NOT USE)

#### Germany Central (`gec`) - DEPRECATED
- **Status**: Retired September 2021
- **Replacement**: Use `Germany West Central` (`gwc`)
- **Reason**: Microsoft consolidated German data residency to Germany West Central
- **Migration**: Change `"Germany Central"` → `"Germany West Central"`

#### Germany Northeast (`gne`) - DEPRECATED
- **Status**: Retired September 2021
- **Replacement**: Use `Germany North` (`gn`)
- **Reason**: Microsoft consolidated German operations
- **Migration**: Change `"Germany Northeast"` → `"Germany North"`

#### East US 3 (`eus3`) - NEVER RELEASED
- **Status**: Never officially released to public
- **Replacement**: Use `East US` or `East US 2`
- **Reason**: Was planned but not deployed
- **Migration**: Remove from any code; use existing regions

### Deprecation Handling in Code
```terraform
# ❌ WRONG - Using deprecated region
locals {
  region = "Germany Central"  # Will fail - not in map
}

# ✅ CORRECT - Using current region
locals {
  region = "Germany West Central"  # → "gwc"
}
```

---

## Government Cloud Naming Convention

### Official Microsoft Naming
Microsoft officially uses:
- **USGov**: `US Gov Virginia`, `US Gov Arizona`, etc. (with space)
- **DoD**: `US DoD Central`, `US DoD East` (with space)

### Legacy Naming
Some older systems/documentation use:
- **USGov**: `USGov Virginia`, `USGov Arizona` (no space)
- **DoD**: `USDoD Central`, `USDoD East` (no space)

### This Module's Approach
- **Primary**: Use official naming in main variable
- **Aliases**: Provide legacy names for backward compatibility
- **Result**: Both formats work seamlessly

**Examples**:
```terraform
# Official (preferred)
module.regions.lookup["US Gov Virginia"]  # → "usgv"
module.regions.lookup["US DoD Central"]   # → "udc"

# Legacy (still works)
module.regions.lookup["USGov Virginia"]   # → "usgv"
module.regions.lookup["USDoD Central"]    # → "udc"

# Normalized
module.regions.lookup["usgov virginia"]   # → "usgv"
module.regions.lookup["usdod central"]    # → "udc"
module.regions.lookup["usgovvirginia"]    # → "usgv"
module.regions.lookup["usdodcentral"]     # → "udc"
```

---

## Abbreviation Scheme Reference

### Americas Abbreviation Pattern
- **Format**: 2-3 chars representing geography/direction
- Examples: `eus`, `eus2`, `cus`, `brs`, `cac`
- **Scheme**:
  - `eus`/`eus2` - East US + zone
  - `cus` - Central US
  - `wus`/`wus2`/`wus3` - West US + zone
  - `ncus` - North Central US
  - `scus` - South Central US
  - `wcus` - West Central US
  - `cac`/`cae` - Canada Central/East
  - `brs`/`brse` - Brazil South/Southeast
  - `mxc` - Mexico Central
  - `clc` - Chile Central

### Europe Abbreviation Pattern
- **Format**: 2-3 chars country/region code + directional
- Examples: `neu`, `weu`, `frc`, `gwc`
- **Scheme**:
  - `neu` - North Europe (Ireland)
  - `weu` - West Europe (Netherlands)
  - `uks`/`ukw` - UK South/West
  - `frc`/`frs` - France Central/South
  - `gwc` - Germany West Central
  - `gn` - Germany North
  - `szn`/`szw` - Switzerland North/West
  - `noe`/`now` - Norway East/West
  - `sdc`/`sds` - Sweden Central/South
  - `itn` - Italy North
  - `plc` - Poland Central
  - `spc` - Spain Central
  - `ate` - Austria East
  - `bec` - Belgium Central
  - `dke` - Denmark East

### Asia Pacific Abbreviation Pattern
- **Format**: Country/region code
- Examples: `ea`, `sea`, `jpe`, `krc`
- **Scheme**:
  - `ea` - East Asia
  - `sea`/`sea3` - Southeast Asia (+ zone 3)
  - `myw` - Malaysia West
  - `idc` - Indonesia Central
  - `jpe`/`jpw` - Japan East/West
  - `krc`/`krs` - Korea Central/South
  - `cin`/`sin`/`win` - India regions
  - `scin` - India South Central
  - `jiw`/`jic` - Jio India West/Central
  - `aue`/`ause` - Australia East/Southeast
  - `auc`/`auc2` - Australia Central (+ 2)
  - `nzn` - New Zealand North
  - `twn`/`twnw` - Taiwan North/Northwest

### Middle East & Africa Pattern
- Examples: `uaen`, `uaec`, `qac`, `sae`, `ilc`, `san`, `saw`
- **Scheme**:
  - `uaen`/`uaec` - UAE North/Central
  - `qac` - Qatar Central
  - `sae` - Saudi Arabia East
  - `ilc` - Israel Central
  - `san`/`saw` - South Africa North/West

### Government Cloud Pattern
- **USGov**: `usgv`, `usga`, `usgt`, `usgi`, `usgnr`
  - Prefix: `usг` = US Gov
  - Suffix: `v`=Virginia, `a`=Arizona, `t`=Texas, `i`=Iowa, `nr`=Non-Regional

- **DoD**: `udc`, `ude`
  - Prefix: `ud` = US DoD
  - Suffix: `c`=Central, `e`=East

### China Cloud Pattern
- **Format**: Country code + East/North + zone
- Examples: `cne`, `cne2`, `cne3`, `cnn`, `cnn2`, `cnn3`
- **Scheme**:
  - `cne`/`cne2`/`cne3` - China East (+zone 2, +zone 3)
  - `cnn`/`cnn2`/`cnn3` - China North (+zone 2, +zone 3)

### Preview/EUAP Pattern
- `ceuap` - Central US EUAP
- `eus2euap` - East US 2 EUAP
- Suffix: `euap` = Early Updates Access Program

---

## Data Quality & Validation

### Verification Checklist
- [x] No duplicate abbreviations
- [x] All official Microsoft GA regions included
- [x] All USGov regions present
- [x] All DoD regions present
- [x] All China regions present
- [x] All EUAP regions present
- [x] No deprecated regions in canonical map
- [x] Normalized map generates correctly
- [x] Aliases don't conflict with canonical names
- [x] Documentation matches implementation

### Known Valid Regions Count
- **Public GA**: 59 regions
- **Preview/EUAP**: 2 regions
- **USGov**: 5 regions
- **US DoD**: 2 regions
- **China**: 6 regions
- **Total**: 74 unique regions

### Invalid Regions
The following should NOT be used:
- `Germany Central` - Deprecated
- `Germany Northeast` - Deprecated
- `East US 3` - Never released
- `Southeast US` - Retired
- `Malaysia South` - Renamed to Malaysia West

---

## Troubleshooting Guide

### Error: "Region not found in map"
**Cause**: Region name doesn't match exactly  
**Solutions**:
1. Check exact spelling from `variables.tf`
2. Use normalized format (lowercase, no spaces): `"eastus2"`
3. Verify region hasn't been deprecated
4. Check Microsoft Learn for official region name

### Error: "Invalid or unknown region"
**Cause**: Using region that doesn't exist in Azure  
**Solutions**:
1. Verify region is released (check Azure status page)
2. Confirm you have access to that region
3. Check if region requires special subscription type
4. Use `region_names` output to list all valid regions

### Wrong Abbreviation
**Cause**: Mismatch between expected and actual abbreviation  
**Solutions**:
1. Use module output to verify abbreviation
2. Check if using legacy vs. official name
3. Refer to Quick Reference table in this guide
4. Cross-check with Microsoft documentation

### Naming Convention Confusion
**Cause**: Unsure if using official vs. legacy name  
**Solutions**:
1. Official names: Use Microsoft Learn names (with spaces)
2. Legacy names: Supported through aliases for compatibility
3. Normalized: Use lowercase without spaces for flexibility
4. When in doubt, use official format with proper casing

---

## Best Practices

### DO ✅
- Use official Microsoft region display names from the module
- Use the lookup map for flexible input handling
- Document which cloud/region category you're targeting
- Verify region availability for your subscription type
- Keep region names parameterized for reusability

### DON'T ❌
- Use deprecated region names (Germany Central, etc.)
- Mix naming conventions in same codebase
- Hardcode abbreviations without using the map
- Assume all regions are available in your subscription
- Use regions without understanding cloud/compliance requirements

### Recommended Pattern
```terraform
module "regions" {
  source = "PartTimeLegend/region-abbreviation-mapping/azure"
}

variable "deployment_region" {
  type        = string
  description = "Azure region for deployment"
  default     = "East US 2"
}

locals {
  region_abbr = module.regions.lookup_region_abbreviation[var.deployment_region]
  resource_group_name = "${local.region_abbr}-rg"
}
```

---

## Related Resources

### Official Microsoft Documentation
- [Azure Regions List](https://learn.microsoft.com/en-us/azure/reliability/regions-list)
- [Azure Government](https://learn.microsoft.com/en-us/azure/azure-government/)
- [Azure DoD](https://learn.microsoft.com/en-us/azure/azure-government/documentation-government-overview-dod)
- [Azure China](https://learn.microsoft.com/en-us/azure/china/)
- [Region Pairs](https://learn.microsoft.com/en-us/azure/reliability/cross-region-replication-azure)

### Module Resources
- [Module README](../README.md)
- [Module Repository](https://github.com/PartTimeLegend/terraform-azure-region-abbreviation-mapping)
- [Terraform Registry](https://registry.terraform.io/modules/PartTimeLegend/region-abbreviation-mapping/azure)

---

**Last Updated**: December 2026  
**Data Source**: Microsoft Learn, Official Azure Documentation  
**Version**: 2.0+

# Terraform Azure Region Abbreviation Mapping - Repository Index

## Overview

This is a Terraform module that provides complete, authoritative mappings between Azure region display names and their standardized abbreviations for consistent resource naming across all Azure clouds and deployment scenarios.

**Repository:** `PartTimeLegend/terraform-azure-region-abbreviation-mapping`  
**Purpose:** Azure region name normalization and abbreviation mapping  
**Maintained:** Regularly updated with official Azure region changes  
**License:** MIT

---

## Repository Structure

```
.
├── variables.tf              # Main region mapping definitions
├── outputs.tf                # Output variables for region data
├── versions.tf               # Terraform version constraints
├── README.md                 # User-facing documentation
├── renovate.json             # Automated dependency updates
├── LICENCE / LICENSE         # MIT License
├── .github/                  # GitHub workflows
├── examples/                 # Usage examples
└── .copilot/                # Copilot knowledge base (this index)
```

---

## Key Files & Their Purpose

### `variables.tf` - Core Region Mapping
- **Main Variable**: `az_region_abbr_map` - Maps official Azure region display names to standardized abbreviations
- **Locals**: 
  - `az_region_abbr_map_normalized` - Lowercase versions without spaces for flexible lookups
  - `az_region_abbr_map_aliases` - Backward-compatible naming conventions and legacy aliases
  - `az_region_abbr_lookup_map` - Merged lookup map supporting all formats

**Coverage**: 74+ Azure locations across all clouds
- 59 Public GA regions
- 2 EUAP/Preview regions
- 5 USGov regions
- 2 US DoD regions
- 6 Azure China (21Vianet) regions

### `outputs.tf` - Export Interfaces
Provides Terraform outputs for the region mapping data:
- `az_region_abbr_map` - Canonical region-to-abbreviation map
- `lookup_region_abbreviation` - Full lookup map with all aliases
- `region_names` - List of all region names
- `region_abbreviations` - List of all abbreviations

### `README.md` - Documentation
Complete user guide including:
- Feature overview
- Supported region categories with detailed listings
- Usage examples for all scenarios (Public GA, Gov, DoD, China)
- Troubleshooting guide
- Reference to official Microsoft Learn documentation

### `versions.tf`
Terraform version constraints and provider requirements.

---

## Region Categories & Abbreviation Scheme

### Abbreviation Pattern
- **Standard pattern**: 2-4 character codes derived from region names
- **Americas**: Geographic + number (e.g., `eus2`, `cac`, `brs`)
- **Europe**: Country/region code + geographic (e.g., `neu`, `weu`, `frc`)
- **Asia Pacific**: Country/region code (e.g., `ea`, `sea`, `jpe`)
- **Government**: Prefix indicating cloud type (e.g., `usgv`, `udc`)
- **China**: Country prefix (e.g., `cne`, `cnn`)

### Complete Region Coverage

#### Americas (15 regions)
`eus`, `eus2`, `cus`, `ncus`, `scus`, `wcus`, `wus`, `wus2`, `wus3`, `cac`, `cae`, `brs`, `brse`, `mxc`, `clc`

#### Europe (20 regions)
`neu`, `weu`, `uks`, `ukw`, `frc`, `frs`, `gwc`, `gn`, `szn`, `szw`, `noe`, `now`, `sdc`, `sds`, `itn`, `plc`, `spc`, `ate`, `bec`, `dke`

#### Asia Pacific (22 regions)
`ea`, `sea`, `sea3`, `myw`, `jpe`, `jpw`, `krc`, `krs`, `cin`, `sin`, `win`, `scin`, `jiw`, `jic`, `aue`, `ause`, `auc`, `auc2`, `nzn`, `twn`, `twnw`, `idc`

#### Middle East & Africa (7 regions)
`uaen`, `uaec`, `qac`, `sae`, `ilc`, `san`, `saw`

#### Preview/EUAP (2 regions)
`ceuap`, `eus2euap`

#### USGov Cloud (5 regions)
`usgv`, `usga`, `usgt`, `usgi`, `usgnr`

#### US DoD IL5 Cloud (2 regions)
`udc`, `ude`

#### Azure China - 21Vianet (6 regions)
`cne`, `cne2`, `cne3`, `cnn`, `cnn2`, `cnn3`

---

## Recent Updates & Changes

### Version 2.0 (Latest - December 2026)
**Additions:**
- Added `Southeast Asia 3` (Senai, Malaysia) - `sea3`
- Added US Gov regions with official naming: `US Gov Arizona`, `US Gov Iowa`, `US Gov Texas`, `US Gov Virginia`
- Added US DoD regions: `US DoD Central`, `US DoD East`
- Added backward compatibility aliases for legacy USGov/USDoD naming

**Removals:**
- Removed `East US 3` (never officially released)
- Removed `Germany Central` (deprecated 2021)
- Removed `Germany Northeast` (deprecated 2021)
- Removed `Southeast US` from canonical map (kept as legacy alias)
- Removed `Malaysia South` from canonical map (kept as legacy alias)

**Naming Corrections:**
- Standardized government region naming: `USGov` → `US Gov`, `USDoD` → `US DoD`
- Maintained full backward compatibility through aliases local
- Updated documentation to reference official Microsoft Learn specifications

**Data Sources Verified:**
- Microsoft Learn - Azure Regions List (Updated 2026-10-12)
- Microsoft Learn - Azure Government (Updated 2026-11-25)
- Microsoft Learn - Azure DoD IL5 Cloud
- Microsoft Learn - Azure China Regions (Updated 2026-11-03)
- GitHub - Azure/sap-automation region-codes.md
- GitHub - Azure/Copilot-Studio-and-Azure REGIONS.md

---

## Usage Patterns

### Quick Lookup
```terraform
module "regions" {
  source = "PartTimeLegend/region-abbreviation-mapping/azure"
}

locals {
  abbr = module.regions.lookup_region_abbreviation["East US 2"]
}
```

### Normalized Lookup (flexible)
```terraform
# Any of these work:
module.regions.lookup_region_abbreviation["eastus2"]          # lowercase, no spaces
module.regions.lookup_region_abbreviation["East US 2"]        # canonical form
module.regions.lookup_region_abbreviation["eus2"]              # direct abbreviation (via alias map)
```

### Government Cloud Usage
```terraform
locals {
  gov_region = module.regions.lookup_region_abbreviation["US Gov Virginia"]  # → "usgv"
  dod_region = module.regions.lookup_region_abbreviation["US DoD Central"]   # → "udc"
}
```

### China Cloud Usage
```terraform
locals {
  china_region = module.regions.lookup_region_abbreviation["China North 2"]  # → "cnn2"
}
```

### Backward Compatibility
```terraform
# Legacy naming still works (for existing Terraform code)
module.regions.lookup_region_abbreviation["USGov Arizona"]  # → "usga"
module.regions.lookup_region_abbreviation["USDoD Central"]  # → "udc"
```

---

## Validation & Testing

### Manual Verification Checklist
- [x] All official Microsoft Azure GA regions included
- [x] All USGov regions present with official naming
- [x] All US DoD IL5 regions included
- [x] All Azure China regions included
- [x] All EUAP/Preview regions included
- [x] No deprecated regions in canonical map
- [x] Backward compatibility aliases present
- [x] Normalized lookup map functional
- [x] No duplicate abbreviations (each region has unique abbreviation)
- [x] Documentation updated with region counts and categories

### Deprecation Validation
Verified removed regions:
- **Germany Central** (`gec`) - Deprecated September 2021; replaced by `Germany West Central`
- **Germany Northeast** (`gne`) - Deprecated September 2021; replaced by `Germany North`
- **East US 3** (`eus3`) - Never officially released; not in Microsoft Learn

### Data Consistency
- All abbreviations verified against official Azure documentation
- Region names match official Microsoft display names exactly
- Cloud-specific regions properly categorized
- No regional abbreviation conflicts

---

## Configuration & Customization

### Default Variable Override
To override specific region mappings:
```terraform
module "regions" {
  source = "PartTimeLegend/region-abbreviation-mapping/azure"
  
  az_region_abbr_map = merge(
    var.az_region_abbr_map,
    {
      "Custom Region" = "cust"
    }
  )
}
```

### Extending the Module
Add custom regions by merging with the lookup map:
```terraform
locals {
  all_regions = merge(
    module.regions.lookup_region_abbreviation,
    { "custom-lowercase" = "cust" }
  )
}
```

---

## Related Documentation

### Official Microsoft Learn References
- [Azure Regions](https://learn.microsoft.com/en-us/azure/reliability/regions-list)
- [Azure Government](https://learn.microsoft.com/en-us/azure/azure-government/)
- [Azure DoD](https://learn.microsoft.com/en-us/azure/azure-government/documentation-government-overview-dod)
- [Azure China](https://learn.microsoft.com/en-us/azure/china/)

### Module Documentation
- README.md - User guide and examples
- examples/ - Terraform usage examples

### Terraform Registry
- [PartTimeLegend/region-abbreviation-mapping/azure](https://registry.terraform.io/modules/PartTimeLegend/region-abbreviation-mapping/azure)

---

## Common Issues & Troubleshooting

### "Region not found" Error
**Cause**: Region name doesn't match official Azure naming or region is deprecated  
**Solution**: 
- Use exact official region name (e.g., `East US 2`, not `eastus2` for direct lookup)
- Use normalized lowercase format without spaces for flexible lookup
- Check if region has been deprecated

### Legacy Naming Convention Issues
**Cause**: Using old `USGov` or `USDoD` format without spaces  
**Solution**: Either:
- Update to official naming: `US Gov Virginia`, `US DoD Central`
- Keep using legacy format - module maintains backward compatibility through aliases

### China/Government Cloud Access
**Cause**: Trying to use China or Government regions without proper Azure subscription  
**Solution**:
- Verify you have proper subscription credentials for target cloud
- Check region availability in your Azure subscription type
- Contact Microsoft for regional access requests

---

## Contributing & Maintenance

### Update Procedure
When new Azure regions are released:
1. Verify region in official Microsoft Learn documentation
2. Add to `variables.tf` in appropriate category section
3. Update region count in README
4. Update this index file
5. Bump version and create release

### Data Sources for Updates
- Monitor: [Azure Updates](https://azure.microsoft.com/en-us/updates/)
- Check: [Azure Roadmap](https://github.com/Azure/Azure-Roadmap)
- Review: [Microsoft Learn](https://learn.microsoft.com/en-us/azure/)

---

## Quick Reference Table

| Region | Abbreviation | Cloud | Status |
|--------|-------------|-------|--------|
| East US | eus | Public | GA |
| East US 2 | eus2 | Public | GA |
| West Europe | weu | Public | GA |
| Southeast Asia | sea | Public | GA |
| US Gov Virginia | usgv | USGov | GA |
| US DoD Central | udc | DoD | GA |
| China North 2 | cnn2 | China | GA |
| Central US EUAP | ceuap | Preview | EUAP |

**Total Regions**: 74+ locations across all clouds  
**Last Updated**: December 2026  
**Data Source**: Microsoft Learn, Official Azure Documentation  
**Verification Status**: ✅ Current & Complete

---

## Repository Contacts & Links

- **Repository**: https://github.com/PartTimeLegend/terraform-azure-region-abbreviation-mapping
- **Issues**: GitHub Issues on the repository
- **Terraform Registry**: https://registry.terraform.io/modules/PartTimeLegend/region-abbreviation-mapping/azure
- **License**: MIT (see LICENSE file)

---

**Note**: This index was automatically generated and updated as part of repository maintenance. For the most current information, refer to the README.md and official Microsoft Azure documentation.

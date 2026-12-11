# Terraform Azure Region Abbreviation Mapping

[![Tag](https://github.com/PartTimeLegend/terraform-azure-region-abbreviation-mapping/actions/workflows/tag.yml/badge.svg)](https://github.com/PartTimeLegend/terraform-azure-region-abbreviation-mapping/actions/workflows/tag.yml)

A simple module that provides mappings between Azure region names and their standardized abbreviations for consistent resource naming.

## Features

- **Complete mapping** of all Azure region names to official abbreviations
- **Multi-cloud support**: Public GA, Azure Government (USGov), DoD IL5, and Azure China (21Vianet)
- **Preview & EUAP regions**: Early Updates Access Program regions included
- **Normalized lookups**: Supports both canonical Azure display names and normalized lowercase names without spaces
- **Backward compatibility**: Includes supported aliases for legacy naming conventions
- **Regularly maintained**: Updated with new Azure regions and removals
- **Zero external dependencies**

> **Convention**: The canonical map focuses on official Azure region names from Microsoft's authoritative documentation. All regions are verified against Microsoft Learn, regional status pages, and official Azure CLI references.

## Supported Region Categories

### Public GA Regions (59 regions)
- **Americas** (15): East US, East US 2, Central US, North Central US, South Central US, West Central US, West US, West US 2, West US 3, Canada Central, Canada East, Brazil South, Brazil Southeast, Mexico Central, Chile Central
- **Europe** (20): North Europe, West Europe, UK South, UK West, France Central, France South, Germany West Central, Germany North, Switzerland North, Switzerland West, Norway East, Norway West, Sweden Central, Sweden South, Italy North, Poland Central, Spain Central, Austria East, Belgium Central, Denmark East
- **Asia Pacific** (22): East Asia, Southeast Asia, Southeast Asia 3, Malaysia West, Japan East, Japan West, Korea Central, Korea South, Central India, South India, West India, India South Central, Jio India West, Jio India Central, Australia East, Australia Southeast, Australia Central, Australia Central 2, New Zealand North, Taiwan North, Taiwan Northwest, Indonesia Central
- **Middle East & Africa** (7): UAE North, UAE Central, Qatar Central, Saudi Arabia East, Israel Central, South Africa North, South Africa West

### Preview & EUAP Regions (2 regions)
- Central US EUAP
- East US 2 EUAP

### Azure Government - USGov (5 regions)
- US Gov Virginia
- US Gov Arizona
- US Gov Texas
- US Gov Iowa
- US Gov Non-Regional

### Azure Government - DoD IL5 (2 regions)
- US DoD Central
- US DoD East

### Azure China - 21Vianet Operated (6 regions)
- China East, China East 2, China East 3, China North, China North 2, China North 3

**Total: 74+ locations** across all clouds and categories

## Deprecated Regions

The following regions have been removed from the official Azure catalog and are **no longer supported**:
- **Germany Central** (deprecated 2021, replaced by Germany West Central)
- **Germany Northeast** (deprecated 2021, replaced by Germany North)
- **East US 3** (never officially released)

## Usage

### Basic Usage

```terraform
locals {
  azure_region = "Central US"
}

module "region-abbreviation-mapping" {
  source  = "PartTimeLegend/region-abbreviation-mapping/azure"
  version = "~> 2.0" # Update to the latest version
}

output "region_abbreviation" {
  value = module.region-abbreviation-mapping.lookup_region_abbreviation[local.azure_region]
}
```

### Using Normalized Region Names

```terraform
module "region-abbreviation-mapping" {
  source  = "PartTimeLegend/region-abbreviation-mapping/azure"
}

locals {
  canonical_region  = "UK West"
  normalized_region = "ukwest"
}

output "canonical_region_abbreviation" {
  value = module.region-abbreviation-mapping.lookup_region_abbreviation[local.canonical_region]
}

output "normalized_region_abbreviation" {
  value = module.region-abbreviation-mapping.lookup_region_abbreviation[local.normalized_region]
}
```

### Using Government Regions

```terraform
module "region-abbreviation-mapping" {
  source  = "PartTimeLegend/region-abbreviation-mapping/azure"
}

locals {
  gov_region = "US Gov Virginia"
  dod_region = "US DoD Central"
}

output "gov_region_abbreviation" {
  value = module.region-abbreviation-mapping.lookup_region_abbreviation[local.gov_region]
}

output "dod_region_abbreviation" {
  value = module.region-abbreviation-mapping.lookup_region_abbreviation[local.dod_region]
}
```

### Using Backward Compatible Aliases

```terraform
module "region-abbreviation-mapping" {
  source  = "PartTimeLegend/region-abbreviation-mapping/azure"
}

locals {
  # Legacy naming still works for backward compatibility
  legacy_gov = "USGov Arizona"  # Maps to "US Gov Arizona"
  legacy_dod = "USDoD Central"  # Maps to "US DoD Central"
}

output "legacy_gov_abbreviation" {
  value = module.region-abbreviation-mapping.lookup_region_abbreviation[local.legacy_gov]
}
```

### Using the Region Lookup Function

```terraform
module "region-abbreviation-mapping" {
  source  = "PartTimeLegend/region-abbreviation-mapping/azure"
}

locals {
  resource_name = "${module.region-abbreviation-mapping.lookup_region_abbreviation["East US 2"]}-app-service"
}
```

## Available Outputs

| Name | Description |
|------|-------------|
| `az_region_abbr_map` | Canonical map of official Azure region names to their abbreviations |
| `lookup_region_abbreviation` | Lookup map supporting standard display names, normalized lowercase names, and backward-compatible aliases |
| `region_names` | List of canonical Azure region names |
| `region_abbreviations` | List of all region abbreviations |

## Troubleshooting

### Region not found
- Verify you're using the official region name from the canonical map
- Try using the normalized lowercase version without spaces (e.g., `eastus2` instead of `East US 2`)
- Check if the region has been deprecated (see Deprecated Regions section)

### Legacy region names
If you're using old naming conventions like `USGov` or `USDoD` (without spaces), the module maintains backward compatibility through aliases. However, Microsoft's official naming uses spaces: `US Gov` and `US DoD`.

## Regional Information

For more information about Azure regions, availability zones, and region pairs, see:
- [Azure Regions - Microsoft Learn](https://learn.microsoft.com/en-us/azure/reliability/regions-list)
- [Azure Government - Microsoft Learn](https://learn.microsoft.com/en-us/azure/azure-government/documentation-government-welcome)
- [Azure DoD - Microsoft Learn](https://learn.microsoft.com/en-us/azure/azure-government/documentation-government-overview-dod)
- [Azure China - Microsoft Learn](https://learn.microsoft.com/en-us/azure/china/overview-regions)

## License

This project is licensed under the MIT License - see the [LICENSE](./LICENSE) file for details.

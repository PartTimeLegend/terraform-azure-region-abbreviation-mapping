# Copilot Knowledge Base - Azure Region Mapping

This directory contains the Copilot knowledge base and skill files for the terraform-azure-region-abbreviation-mapping repository.

## Purpose

These files provide structured knowledge about the repository's design, conventions, and content to help Copilot and future contributors understand and maintain this Terraform module.

## Files in This Directory

### 1. **index.md** (326 lines)
**Repository Index & Overview**

The main entry point for understanding this repository's structure and purpose.

**Contains:**
- Repository overview and links
- File structure explanation
- Key file descriptions
- Region categories and abbreviation scheme
- Complete region coverage breakdown (74+ locations)
- Usage patterns and examples
- Validation checklist
- Configuration and customization options
- Contributing guidelines

**Use This When:** You need to understand the overall repository structure or want a quick reference of what's available.

---

### 2. **region-mapping-skill.md** (532 lines)
**Comprehensive Azure Region Handling Skill Guide**

Detailed guide covering everything about Azure regions and how they're used in this module.

**Contains:**
- Understanding Azure region nomenclature
  - Official names vs internal IDs vs abbreviations
  - Naming conventions and formats
- Complete region categories (74+ locations)
  - Public GA regions (Americas, Europe, Asia Pacific, Middle East & Africa)
  - Preview/EUAP regions
  - Azure Government regions (USGov and DoD IL5)
  - Azure China regions (21Vianet operated)
- Mapping data structure
  - Variable definitions and types
  - Local transformation logic
  - Alias handling and merging
- Common lookup patterns
  - Direct lookups
  - Flexible/normalized lookups
  - Output-based lookups
  - List extraction examples
- Deprecated regions
  - Details on removed regions
  - Migration paths
  - Handling strategies
- Government cloud naming
  - Official vs legacy conventions
  - Both formats supported
- Abbreviation scheme reference
  - Pattern breakdown by geography
  - Examples for each cloud type
- Data quality & validation
  - Verification checklist
  - Valid region counts
  - Invalid regions documented
- Troubleshooting guide
  - Common errors and solutions
  - Best practices and anti-patterns

**Use This When:** You're working with Azure regions, need to understand the mapping system, or are troubleshooting region lookup issues.

---

### 3. **CHANGELOG.md** (358 lines)
**Complete Change History**

Comprehensive changelog documenting all updates to this module.

**Contains:**
- **Version 2.0.0** (December 2026) - Latest
  - Major changes summary
  - Detailed additions (7 new regions)
  - Detailed changes (naming standardization)
  - Detailed fixes (3 regions removed)
  - Deprecation notices
  - Backward compatibility notes
  - Data sources cited
- Breaking changes explanation
  - Removed regions and their replacements
  - Migration mitigation strategies
- Migration guide
  - Deprecated regions to update
  - Optional naming updates
  - New regions available for use
- Testing & validation results
- Data quality metrics
  - Coverage completeness table
  - Validation results (all passing)
- Contributor guidelines
  - Adding new regions procedure
  - Removing/deprecating regions
  - Version management
- Known issues & limitations
  - Regional access restrictions
  - Service availability gaps
  - EUAP limitations
- Version compatibility
  - Terraform support
  - Semantic versioning scheme
- Release process details
  - Versioning rules
  - Release checklist
  - Release schedule

**Use This When:** You need to understand what changed, track version history, or understand the deprecation and migration paths.

---

### 4. **UPDATE-SUMMARY.md** (510 lines)
**Executive Summary of Current Update (December 2026)**

Comprehensive summary of the major v2.0.0 update and its rationale.

**Contains:**
- Executive summary
- Detailed changes made
  - variables.tf updates (3 removed, 7 added)
  - Locals reorganization (aliases and normalization)
  - README expansion
  - Knowledge base files created
- Data verification
  - 6 authoritative sources cited
  - 11-point validation checklist (all passing)
- Regional coverage summary
  - Complete inventory table
  - Official regions by cloud
- Backward compatibility details
  - Maintained features
  - Migration path information
- Files modified and created
  - Quick overview of changes
  - File size and line counts
- Testing & verification
  - Automated validation results
  - Manual verification checklist
- Breaking changes & deprecations
  - What was removed and why
  - Mitigation strategies
  - Recommended updates
- Usage examples
  - Quick start
  - Government clouds
  - Flexible lookups
- Documentation links
  - Internal references
  - Official Microsoft documentation
- Next steps & recommendations
  - Immediate actions
  - Short-term initiatives
  - Long-term maintenance
  - Monitoring procedures
- Summary statistics
  - Files modified/created
  - Total documentation added
  - Validation results

**Use This When:** You want to understand what changed in v2.0.0, the rationale behind changes, or need to communicate updates to others.

---

## How to Use These Files

### For Copilot
These files are automatically indexed and searched by Copilot to provide context-aware assistance for:
- Understanding repository structure
- Generating code examples
- Explaining region handling
- Troubleshooting issues
- Validating changes

Copilot will reference these files when answering questions about:
- Azure regions and their abbreviations
- Module usage and examples
- Deprecated regions and migration
- Module maintenance and updates

### For Developers
Use these files to:
1. **Learn the codebase**: Start with `index.md` for overview
2. **Understand regions**: Read `region-mapping-skill.md` for detailed knowledge
3. **Track changes**: Refer to `CHANGELOG.md` for version history
4. **Plan updates**: Use `UPDATE-SUMMARY.md` for context on recent changes

### For Contributors
Reference these files when:
- Adding new regions (see CHANGELOG.md "Contributor Guidelines")
- Fixing bugs or making changes (understand current state via UPDATE-SUMMARY.md)
- Writing documentation (use existing patterns in index.md and region-mapping-skill.md)
- Creating releases (follow procedures in CHANGELOG.md)

### For CI/CD & Automation
These files can be parsed to:
- Extract region lists automatically
- Validate region data
- Generate documentation
- Monitor for new Azure regions
- Track version history programmatically

---

## Information Architecture

```
Knowledge Base Hierarchy:

📄 index.md (What is this?)
   ├─ Overview of repository
   ├─ File structure
   └─ Quick reference

📄 region-mapping-skill.md (How do I use it?)
   ├─ Detailed concepts
   ├─ Usage patterns
   ├─ Troubleshooting
   └─ Best practices

📄 CHANGELOG.md (What changed?)
   ├─ Version history
   ├─ Deprecations
   ├─ Contributors guide
   └─ Release process

📄 UPDATE-SUMMARY.md (Why did it change?)
   ├─ Change rationale
   ├─ Verification data
   ├─ Migration path
   └─ Next steps
```

---

## Key Concepts Reference

### Azure Region Types
- **Public GA**: Standard Azure regions available globally (59 regions)
- **Preview/EUAP**: Early access regions for testing (2 regions)
- **USGov Cloud**: For US Government agencies (5 regions)
- **DoD IL5 Cloud**: For Department of Defense (2 regions)
- **Azure China**: Sovereign cloud by 21Vianet (6 regions)

### Module Data Structure
- **Variable**: `az_region_abbr_map` - Official region-to-abbreviation mapping
- **Local**: `az_region_abbr_map_normalized` - Lowercase, space-free versions
- **Local**: `az_region_abbr_map_aliases` - Backward compatibility and alternatives
- **Local**: `az_region_abbr_lookup_map` - Merged lookup supporting all formats

### Key Facts
- **Total Regions**: 74 official + 81 total (including aliases and normalized)
- **Unique Abbreviations**: All abbreviations are unique (no conflicts)
- **Backward Compatible**: All v1.x code continues to work
- **Data Sources**: Verified against 6 authoritative Microsoft sources
- **Last Updated**: December 2026

---

## Maintenance & Updates

### When Adding New Regions
1. Verify in Microsoft Learn official documentation
2. Update `variables.tf` with new region
3. Update region count in `README.md`
4. Document in `CHANGELOG.md`
5. Update this knowledge base if appropriate

### When Deprecating Regions
1. Document deprecation in `CHANGELOG.md`
2. Add to `az_region_abbr_map_aliases` as fallback
3. Update `region-mapping-skill.md` deprecation section
4. Create migration guide

### When Making Major Updates
1. Update `UPDATE-SUMMARY.md` with new information
2. Update all affected knowledge base files
3. Bump version in `CHANGELOG.md`
4. Document changes in `index.md`

---

## Related Documentation

### In This Repository
- **README.md** - User-facing module documentation
- **variables.tf** - Core region definitions with inline comments
- **outputs.tf** - Export interfaces for region data
- **examples/** - Usage examples and patterns

### Official Microsoft
- [Azure Regions List](https://learn.microsoft.com/en-us/azure/reliability/regions-list)
- [Azure Government](https://learn.microsoft.com/en-us/azure/azure-government/)
- [Azure DoD](https://learn.microsoft.com/en-us/azure/azure-government/documentation-government-overview-dod)
- [Azure China](https://learn.microsoft.com/en-us/azure/china/)

### Terraform Registry
- [Module Page](https://registry.terraform.io/modules/PartTimeLegend/region-abbreviation-mapping/azure)

---

## Quick Links

| Need | File | Section |
|------|------|---------|
| Repository overview | index.md | Overview |
| Region definitions | index.md | Region Categories |
| How to use module | region-mapping-skill.md | Common Lookup Patterns |
| Deprecated regions | region-mapping-skill.md | Deprecated Regions & Handling |
| Troubleshooting | region-mapping-skill.md | Troubleshooting Guide |
| What changed | CHANGELOG.md | [2.0.0] - December 2026 |
| Breaking changes | CHANGELOG.md | Breaking Changes |
| How to add regions | CHANGELOG.md | Contributor Guidelines |
| Why changes were made | UPDATE-SUMMARY.md | Executive Summary |
| Data verification | UPDATE-SUMMARY.md | Data Verification |

---

## Questions?

Refer to the appropriate knowledge base file:
- **What is this module?** → Start with `index.md`
- **How do I use it?** → See `region-mapping-skill.md`
- **What changed?** → Check `CHANGELOG.md`
- **Why did it change?** → Read `UPDATE-SUMMARY.md`
- **How do I add regions?** → Follow `CHANGELOG.md` Contributor Guidelines

---

**Last Updated**: December 2026  
**Knowledge Base Version**: 1.0  
**Status**: ✅ Current & Complete

For updates and improvements to this knowledge base, see the main repository documentation.

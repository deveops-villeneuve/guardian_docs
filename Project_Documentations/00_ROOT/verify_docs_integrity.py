import os
import sys
from pathlib import Path

# The Documentation Pillars (30 Pillars - Sprint 46)
PILLARS = [
    "00_ROOT",
    "01_FOLDERS_FILES_MANAGEMENT",
    "02_01_Zero_Day_Genesis",
    "02_Source_Code_Management",
    "03_Testing",
    "04_Architecture",
    "04_As_Is",
    "05_Design",
    "05_Sprints",
    "05_infrastructure",
    "06_Cycles",
    "07_Components",
    "07_Neural_Core",
    "08_Technical",
    "09_Guides",
    "10_Planning",
    "11_Reports",
    "12_Schema_Horus_Protocol",
    "13_Historical",
    "14_Genesis",
    "15_Knowledge",
    "16_Mockups_ISIS",
    "17_Decree_Schema",
    "18_Guardian_CLI",
    "19_Mockups_THOTH_GCP",
    "20_Mockups_AMON_AZURE_CLOUD",
    "21_Mockups_RA_AWS_CLOUD",
    "21_Visual_material",
    "99_VISUAL_GOVERNANCE",
    "Enterprise_Guardian_Orcestrations_EGO",
    "Manifest_Guardian_Agent_Enterprise",
]

# The Sovereign Codex (Sprint 46 - NotebookLM Integration)
CODEX_VOLUMES = [
    "Vol_1_Genesis",
    "Vol_2_Neural_Core",
    "Vol_3_Sovereign_Shield",
    "Vol_4_Terra_Firma",
    "Vol_5_Guardian_Manual",
]

# Robustly find DOCS_ROOT relative to this script's location
# Script is in: Project_Documentations/00_ROOT/verify_docs_integrity.py
# DOCS_ROOT is: Project_Documentations/
DOCS_ROOT = Path(__file__).resolve().parent.parent
CODEX_ROOT = DOCS_ROOT.parent / "The_Sovereign_Codex"


def check_pillar_existence():
    """Verifies that all 16 pillars exist."""
    missing = []
    for pillar in PILLARS:
        path = DOCS_ROOT / pillar
        if not path.exists():
            missing.append(pillar)
    return missing


def check_indexes():
    """Verifies that every directory has an INDEX.md or at least one .md file."""
    issues = []
    for root, dirs, files in os.walk(DOCS_ROOT):
        # Skip hidden folders and specific ignores
        if "/." in root or "__pycache__" in root:
            continue

        # Skip noise directories
        if any(
            x in root
            for x in ["node_modules", "v1_backup", ".backup", "/dist", "/build"]
        ):
            continue

        path = Path(root)

        # Check if empty
        if not dirs and not files:
            issues.append(f"❌ ORPHAN (Empty): {path.relative_to(DOCS_ROOT.parent)}")
            continue

        # Check for Markdown content
        has_md = any(f.endswith(".md") for f in files)
        if not has_md:
            # Maybe it's just a container for images?
            has_media = any(
                f.endswith((".png", ".jpg", ".json", ".yaml", ".py", ".go"))
                for f in files
            )
            if not has_media:
                issues.append(
                    f"⚠️ CONTENTLESS (No MD/Media): {path.relative_to(DOCS_ROOT.parent)}"
                )

    return issues


# Satellites to Audit (The Outer Rim)
SATELLITES = [
    "infrastructure",
    "scripts",
    "utils",
    "static",
    "podman-guardian-mini",
    "podman-guardian-aws-full-deploy",
    "examples",
]


def check_satellites():
    """Verifies that Satellite Systems have their 'Passports' (README.md)."""
    issues = []
    repo_root = DOCS_ROOT.parent.parent  # /home/.../guardian_agent_enterprise

    for sat in SATELLITES:
        path = repo_root / sat
        if not path.exists():
            continue  # Maybe it was deleted, that's fine.

        # Check for Passport
        passport = path / "README.md"
        if not passport.exists():
            issues.append(f"🛰️  ILLEGAL ALIEN (No Passport): {sat} needs a README.md")

    return issues


def check_codex():
    """Verifies The Sovereign Codex integrity (Sprint 46)."""
    issues = []
    
    if not CODEX_ROOT.exists():
        issues.append("📜 CODEX MISSING: The_Sovereign_Codex/ not found")
        return issues
    
    # Check volumes
    for volume in CODEX_VOLUMES:
        vol_path = CODEX_ROOT / volume
        if not vol_path.exists():
            issues.append(f"📕 VOLUME MISSING: {volume}")
            continue
        
        # Check for README
        readme = vol_path / "README.md"
        if not readme.exists():
            issues.append(f"📄 VOLUME NO README: {volume}")
        
        # Count chapters
        chapters = list(vol_path.glob("Chapter_*.md"))
        if len(chapters) == 0:
            issues.append(f"📖 VOLUME EMPTY: {volume} has no chapters")
    
    # Check master index
    index = CODEX_ROOT / "00_CODEX_INDEX.md"
    if not index.exists():
        issues.append("📋 CODEX INDEX MISSING: 00_CODEX_INDEX.md")
    
    return issues


def main():
    print("🛡️  Guardian Documentation Integrity Check 🛡️")
    print(f"📍 Execution Location: {DOCS_ROOT}")
    print("==============================================")

    # 1. Pillar Check
    print(f"🔍 Checking {len(PILLARS)} Pillars...")
    missing_pillars = check_pillar_existence()
    if missing_pillars:
        print(f"❌ CRITICAL: Missing Pillars: {missing_pillars}")
        sys.exit(1)
    print(f"✅ All {len(PILLARS)} Pillars Found.")

    # 2. Sovereign Codex Check (Sprint 46)
    print(f"\n📜 Checking The Sovereign Codex ({len(CODEX_VOLUMES)} Volumes)...")
    codex_issues = check_codex()
    if codex_issues:
        print(f"⚠️  Found {len(codex_issues)} Codex Issues:")
        for issue in codex_issues:
            print(f"   {issue}")
    else:
        print(f"✅ The Sovereign Codex is intact ({len(CODEX_VOLUMES)} Volumes).")

    # 3. Satellite Check (The Outer Rim)
    print("\n🔍 Scanning Satellite Systems (The Outer Rim)...")
    satellite_issues = check_satellites()
    if satellite_issues:
        print(f"❌ Found {len(satellite_issues)} Satellite Violations:")
        for issue in satellite_issues:
            print(issue)
        # We don't exit here yet, we want to see Deep Scan too
    else:
        print("✅ All Satellites have Passports.")

    # 4. Deep Content Check
    print("\n🔍 Deep Scanning for Gaps...")
    issues = check_indexes()
    if issues:
        print(f"❌ Found {len(issues)} Deep Scan Violations:")
        for issue in issues:
            print(issue)

    all_issues = issues + satellite_issues + codex_issues

    if all_issues:
        print(f"\n❌ Total Issues Found: {len(all_issues)}")
        print("ACTION REQUIRED: Please fix the violations above.")
        sys.exit(1)

    print("✅ No Gaps Detected. The Truth is Solid.")


if __name__ == "__main__":
    main()

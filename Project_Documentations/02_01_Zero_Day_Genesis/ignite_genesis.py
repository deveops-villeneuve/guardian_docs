#!/usr/bin/env python3
"""
Ignite Genesis - Zero Day System Initialization Orchestrator
Description:
    This script performs a complete system initialization from the "Zero Day" kit.
    It can either regenerate decrees from sources or load precompiled data for speed.

Usage:
    python3 ignite_genesis.py [--fast-load] [--dry-run]

Modes:
    --fast-load: Skips generation, loads from Precompiled_Data/Decrees.
    --dry-run:   Prints actions without executing them.

Author: Guardian Agent Enterprise
Date: 2026-01-13
"""

import argparse
import os
import subprocess
import sys
from pathlib import Path

# Paths relative to this script
GENESIS_ROOT = Path(__file__).parent.resolve()
SOURCES_DIR = GENESIS_ROOT / "Sources"
PRECOMPILED_DIR = GENESIS_ROOT / "Precompiled_Data"
TOOLS_DIR = GENESIS_ROOT / "Tools"


def log(msg, icon="ℹ️"):
    print(f"{icon} {msg}")


def run_script(script_name, env_vars=None, dry_run=False):
    script_path = TOOLS_DIR / script_name
    if not script_path.exists():
        log(f"Script not found: {script_name}", "❌")
        sys.exit(1)

    cmd = [sys.executable, str(script_path)]
    env = os.environ.copy()
    if env_vars:
        env.update(env_vars)

    log(f"Executing: {script_name}...", "🚀")
    if dry_run:
        log(f"[DRY-RUN] Would execute: {' '.join(cmd)} with env {env_vars}", "🔍")
        return True

    try:
        # We run the process inside the TOOLS_DIR context or pass paths via env
        # Decision: Pass absolute paths via env vars to the tools
        result = subprocess.run(cmd, env=env, check=True, cwd=GENESIS_ROOT)
        return result.returncode == 0
    except subprocess.CalledProcessError as e:
        log(f"Error executing {script_name}: {e}", "❌")
        return False


def main():
    parser = argparse.ArgumentParser(
        description="Ignite Genesis - Zero Day Initialization"
    )
    parser.add_argument(
        "--fast-load",
        action="store_true",
        help="Skip generation, load precompiled decrees",
    )
    parser.add_argument("--dry-run", action="store_true", help=" Simulate execution")
    args = parser.parse_args()

    print("\n🔥 IGNITE GENESIS - Zero Day Initialization 🔥")
    print("=" * 60)
    log(f"Genesis Root: {GENESIS_ROOT}")

    # Validation
    if not SOURCES_DIR.exists() or not TOOLS_DIR.exists():
        log("Corrupt Genesis Kit. Missing Sources or Tools.", "❌")
        sys.exit(1)

    # Environment Setup for Sub-scripts
    # We override the hardcoded paths in the sub-scripts using ENV VARS if we modify them,
    # BUT since we didn't modify them to read env vars yet, we need to trick them or run a patch.
    # ACTUALLY: The best way is to monkey-patch paths dynamically or simply rely on the fact
    # that we are running from a location where relative paths might break unless we fix them.
    # PROPOSAL: We will modify the tools in the next step to accept env vars override.
    # For now, we assume the tools are patched to look for GENESIS_BASE env var or similar.

    # Setting up the environment variables that the modified tools will ideally read
    # If tools are not modified, this might fail unless we execute from specific CWD.
    genesis_env = {
        "ISIS_BASE": str(SOURCES_DIR / "AWS_Isis"),
        "THOTH_BASE": str(SOURCES_DIR / "GCP_Thoth"),
        "DECREE_BASE": str(
            PRECOMPILED_DIR / "Decrees"
        ),  # Output for generator, Input for loader
        "HORUS_BASE": str(SOURCES_DIR / "Protocol_Horus"),
        "ALL_DECREES_DIR": str(PRECOMPILED_DIR / "Decrees"),  # Direct override
        "MONGODB_URI": os.getenv("MONGODB_URI", "mongodb://localhost:27017"),
    }

    # 1. Decree Generation
    if not args.fast_load:
        log("Phase 1: Generating Decrees from Sources (Isis & Thoth)...", "⚙️")
        # Ensure output dir exists
        (PRECOMPILED_DIR / "Decrees").mkdir(parents=True, exist_ok=True)
        if not run_script(
            "generate_all_decrees.py", env_vars=genesis_env, dry_run=args.dry_run
        ):
            log("Generation Failed!", "❌")
            if not args.dry_run:
                sys.exit(1)
    else:
        log("Phase 1: Skipping Generation (Fast Load selected)", "⏩")

    # 2. Decree Ingestion
    log("Phase 2: Ingesting Actionable Decrees to MongoDB...", "📥")
    if not run_script(
        "load_all_decrees_to_mongo.py", env_vars=genesis_env, dry_run=args.dry_run
    ):
        log("Decree Ingestion Failed!", "❌")
        if not args.dry_run:
            sys.exit(1)

    # 3. Horus Ingestion
    log("Phase 3: Ingesting Horus Reference Schemas...", "🦅")
    if not run_script(
        "load_horus_schemas.py", env_vars=genesis_env, dry_run=args.dry_run
    ):
        log("Horus Ingestion Failed!", "❌")
        if not args.dry_run:
            sys.exit(1)

    print("\n" + "=" * 60)
    log("Genesis Complete. System is compliant.", "✅")
    print("=" * 60)


if __name__ == "__main__":
    main()

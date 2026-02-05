"""
Risk Classification Module for Decree Generator.

Contains patterns and functions for classifying AWS/GCP operations by risk level.
"""

import re

# Risk patterns - operations that can cause security exposure
HIGH_RISK_PATTERNS: list[str] = [
    r"^Put",  # Writing/modifying
    r"^Create",  # Creating resources
    r"^Delete",  # Destroying resources
    r"^Update",  # Modifying
    r"^Modify",  # Modifying
    r"^Enable",  # Enabling features
    r"^Disable",  # Disabling features
    r"^Attach",  # Attaching policies/resources
    r"^Detach",  # Detaching
    r"^Revoke",  # Revoking access
    r"^Grant",  # Granting access
    r"^Add",  # Adding
    r"^Remove",  # Removing
    r"^Set",  # Setting configuration
    r"^Start",  # Starting services
    r"^Stop",  # Stopping
    r"^Terminate",  # Terminating
    r"^Register",  # Registering
    r"^Deregister",  # Deregistering
]

MEDIUM_RISK_PATTERNS: list[str] = [
    r"^Tag",  # Tagging
    r"^Untag",  # Untagging
    r"^Import",  # Importing
    r"^Export",  # Exporting
    r"^Copy",  # Copying
    r"^Reset",  # Resetting
    r"^Restore",  # Restoring
    r"^Replicate",  # Replicating
]

LOW_RISK_PATTERNS: list[str] = [
    r"^Get",  # Reading
    r"^List",  # Listing
    r"^Describe",  # Describing
    r"^Search",  # Searching
    r"^Query",  # Querying
    r"^Check",  # Checking
    r"^Validate",  # Validating
    r"^Test",  # Testing
    r"^Simulate",  # Simulating
]

# Security-critical keywords
SECURITY_KEYWORDS: list[str] = [
    "Policy",
    "Permission",
    "Access",
    "Encryption",
    "Security",
    "Key",
    "Secret",
    "Password",
    "Credential",
    "Auth",
    "IAM",
    "Role",
    "User",
    "Group",
    "Principal",
    "Trust",
    "Certificate",
    "Firewall",
    "VPC",
    "Subnet",
    "NetworkAcl",
    "SecurityGroup",
    "Public",
    "Private",
    "MFA",
    "Token",
    "Session",
    "Identity",
]


def get_action_type(operation: str) -> str:
    """Determine action type based on operation patterns."""
    for pattern in HIGH_RISK_PATTERNS:
        if re.match(pattern, operation, re.IGNORECASE):
            if any(
                kw in operation
                for kw in ["Delete", "Remove", "Revoke", "Terminate", "Detach"]
            ):
                return "TERMINATE"
            elif any(
                kw in operation
                for kw in [
                    "Put",
                    "Create",
                    "Enable",
                    "Attach",
                    "Set",
                    "Update",
                    "Modify",
                ]
            ):
                return "AUTO_REMEDIATE"
            else:
                return "BLOCK"

    for pattern in MEDIUM_RISK_PATTERNS:
        if re.match(pattern, operation, re.IGNORECASE):
            return "FLAG_ONLY"

    return "MONITOR"


def get_risk_level(operation: str) -> str:
    """Determine risk level based on patterns and keywords."""
    has_security_keyword = any(
        kw.lower() in operation.lower() for kw in SECURITY_KEYWORDS
    )

    for pattern in HIGH_RISK_PATTERNS:
        if re.match(pattern, operation, re.IGNORECASE):
            return "CRITICAL" if has_security_keyword else "HIGH"

    for pattern in MEDIUM_RISK_PATTERNS:
        if re.match(pattern, operation, re.IGNORECASE):
            return "MEDIUM"

    return "LOW"


def get_priority(risk_level: str, action_type: str) -> str:
    """Get decree priority based on risk and action."""
    if risk_level == "CRITICAL" or action_type == "TERMINATE":
        return "EMERGENCY"
    elif risk_level == "HIGH" or action_type == "AUTO_REMEDIATE":
        return "HIGH"
    elif risk_level == "MEDIUM" or action_type == "BLOCK":
        return "MEDIUM"
    return "LOW"


def get_tier(action_type: str, risk_level: str) -> str:
    """Get required tier for decree."""
    if action_type == "TERMINATE" or risk_level == "CRITICAL":
        return "PLATINUM"
    elif action_type in ["AUTO_REMEDIATE", "BLOCK"] or risk_level == "HIGH":
        return "PREMIUM"
    return "STANDARD"

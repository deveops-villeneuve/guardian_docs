"""
Decree generation configuration - action types, priorities, and categories.
"""

# Action type mappings based on operation prefixes
ACTION_MAPPINGS = {
    "Delete": "TERMINATE",
    "Remove": "TERMINATE",
    "Revoke": "AUTO_REMEDIATE",
    "Disable": "AUTO_REMEDIATE",
    "Deactivate": "AUTO_REMEDIATE",
    "Block": "BLOCK",
    "Deny": "BLOCK",
    "Create": "FLAG_ONLY",
    "Put": "FLAG_ONLY",
    "Attach": "FLAG_ONLY",
    "Add": "FLAG_ONLY",
    "Update": "FLAG_ONLY",
    "Modify": "FLAG_ONLY",
    "Get": "MONITOR",
    "List": "MONITOR",
    "Describe": "MONITOR",
}

# Priority mappings
PRIORITY_MAPPINGS = {
    "TERMINATE": "EMERGENCY",
    "AUTO_REMEDIATE": "HIGH",
    "BLOCK": "CRITICAL",
    "FLAG_ONLY": "MEDIUM",
    "MONITOR": "LOW",
}

# Category mappings by service
DECREE_SERVICE_CATEGORIES = {
    # Security
    "iam": "security",
    "kms": "security",
    "secretsmanager": "security",
    "securityhub": "security",
    "guardduty": "security",
    "inspector": "security",
    "macie": "security",
    "sso": "security",
    "identity-store": "security",
    "waf": "security",
    "wafv2": "security",
    "shield": "security",
    "sso-admin": "security",
    "accessanalyzer": "security",
    # Compute
    "ec2": "compute",
    "lambda": "compute",
    "lightsail": "compute",
    "batch": "compute",
    "autoscaling": "compute",
    "elasticbeanstalk": "compute",
    # Storage
    "s3": "storage",
    "s3control": "storage",
    "ebs": "storage",
    "efs": "storage",
    "fsx": "storage",
    "backup": "storage",
    # Network
    "vpc": "network",
    "elb": "network",
    "elbv2": "network",
    "route53": "network",
    "cloudfront": "network",
    "apigateway": "network",
    "apigatewayv2": "network",
    "directconnect": "network",
    "globalaccelerator": "network",
    # Database
    "rds": "database",
    "dynamodb": "database",
    "elasticache": "database",
    "redshift": "database",
    "neptune": "database",
    "docdb": "database",
    "opensearch": "database",
    "opensearchserverless": "database",
    # Analytics
    "athena": "analytics",
    "emr": "analytics",
    "glue": "analytics",
    "kinesis": "analytics",
    "quicksight": "analytics",
    # Management
    "organizations": "governance",
    "cloudformation": "governance",
    "config": "governance",
    "cloudwatch": "monitoring",
    "cloudtrail": "monitoring",
    "events": "monitoring",
    # Messaging
    "sns": "messaging",
    "sqs": "messaging",
    "ses": "messaging",
    # Containers
    "ecr": "containers",
    "ecr-public": "containers",
    "ecs": "containers",
    "eks": "containers",
}

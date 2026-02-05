"""
Service Categories Mapping for Decree Generator.

Maps AWS/GCP services to batch categories for organized decree generation.
"""

# Service categories organized by domain
SERVICE_CATEGORIES: dict[str, str] = {
    # Security & Identity (Batch 1)
    "iam": "01_security_identity",
    "kms": "01_security_identity",
    "secretsmanager": "01_security_identity",
    "securityhub": "01_security_identity",
    "guardduty": "01_security_identity",
    "inspector": "01_security_identity",
    "macie": "01_security_identity",
    "sso": "01_security_identity",
    "sso-admin": "01_security_identity",
    "acm": "01_security_identity",
    "waf": "01_security_identity",
    "wafv2": "01_security_identity",
    "shield": "01_security_identity",
    "cognito": "01_security_identity",
    "verifiedpermissions": "01_security_identity",
    "identitystore": "01_security_identity",
    "detective": "01_security_identity",
    "accessanalyzer": "01_security_identity",
    # Compute (Batch 2)
    "ec2": "02_compute",
    "lambda": "02_compute",
    "ecs": "02_compute",
    "eks": "02_compute",
    "batch": "02_compute",
    "lightsail": "02_compute",
    "imagebuilder": "02_compute",
    "autoscaling": "02_compute",
    "elasticbeanstalk": "02_compute",
    "apprunner": "02_compute",
    # Storage (Batch 3)
    "s3": "03_storage",
    "s3control": "03_storage",
    "efs": "03_storage",
    "fsx": "03_storage",
    "glacier": "03_storage",
    "backup": "03_storage",
    "ebs": "03_storage",
    "s3tables": "03_storage",
    "s3outposts": "03_storage",
    # Database (Batch 4)
    "rds": "04_database",
    "dynamodb": "04_database",
    "elasticache": "04_database",
    "redshift": "04_database",
    "neptune": "04_database",
    "docdb": "04_database",
    "opensearch": "04_database",
    "opensearchserverless": "04_database",
    "dax": "04_database",
    "memorydb": "04_database",
    "timestream": "04_database",
    # Network (Batch 5)
    "vpc": "05_network",
    "route53": "05_network",
    "cloudfront": "05_network",
    "elb": "05_network",
    "elbv2": "05_network",
    "apigateway": "05_network",
    "apigatewayv2": "05_network",
    "networkmanager": "05_network",
    "vpc-lattice": "05_network",
    "globalaccelerator": "05_network",
    "directconnect": "05_network",
    "route53resolver": "05_network",
    "network-firewall": "05_network",
    "transit-gateway": "05_network",
    # Management & Governance (Batch 6)
    "organizations": "06_governance",
    "config": "06_governance",
    "cloudtrail": "06_governance",
    "cloudwatch": "06_governance",
    "logs": "06_governance",
    "events": "06_governance",
    "cloudformation": "06_governance",
    "servicecatalog": "06_governance",
    "ssm": "06_governance",
    "controltower": "06_governance",
    # AI/ML (Batch 7)
    "bedrock": "07_ai_ml",
    "sagemaker": "07_ai_ml",
    "rekognition": "07_ai_ml",
    "comprehend": "07_ai_ml",
    "textract": "07_ai_ml",
    "polly": "07_ai_ml",
    "transcribe": "07_ai_ml",
    "translate": "07_ai_ml",
    "lex": "07_ai_ml",
    "bedrock-agentcore-control": "07_ai_ml",
    # Analytics (Batch 8)
    "athena": "08_analytics",
    "emr": "08_analytics",
    "glue": "08_analytics",
    "kinesis": "08_analytics",
    "quicksight": "08_analytics",
    "dataexchange": "08_analytics",
    "databrew": "08_analytics",
    "firehose": "08_analytics",
    "msk": "08_analytics",
    # Containers (Batch 9)
    "ecr": "09_containers",
    "ecr-public": "09_containers",
    # IoT (Batch 10)
    "iot": "10_iot",
    "iotanalytics": "10_iot",
    "iotevents": "10_iot",
    "iotwireless": "10_iot",
    "greengrass": "10_iot",
    # Media (Batch 11)
    "mediastore": "11_media",
    "mediapackage": "11_media",
    "mediapackagev2": "11_media",
    "mediaconvert": "11_media",
    "medialive": "11_media",
    "ivs": "11_media",
    # Application Integration (Batch 12)
    "sns": "12_integration",
    "sqs": "12_integration",
    "stepfunctions": "12_integration",
    "eventbridge": "12_integration",
    "appflow": "12_integration",
    "mq": "12_integration",
    "scheduler": "12_integration",
}


def get_batch_for_service(service: str) -> str:
    """Get the batch category for a given service."""
    raw_service = service.replace("gcp_", "")
    if service.startswith("gcp_"):
        return "gcp_services"
    return SERVICE_CATEGORIES.get(raw_service, "99_other")

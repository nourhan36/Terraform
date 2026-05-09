import json
import os
import urllib.parse
import boto3

ses = boto3.client("ses")

FROM_EMAIL = os.environ["FROM_EMAIL"]
TO_EMAIL = os.environ["TO_EMAIL"]


def lambda_handler(event, context):
    print("Received event:")
    print(json.dumps(event))

    records = event.get("Records", [])

    for record in records:
        bucket = record["s3"]["bucket"]["name"]
        key = urllib.parse.unquote_plus(record["s3"]["object"]["key"])
        event_name = record.get("eventName", "Unknown")

        subject = "Terraform state file changed"
        body = f"""
Terraform state file was changed.

Event: {event_name}
Bucket: {bucket}
Key: {key}

This usually means terraform apply modified the infrastructure state.
"""

        ses.send_email(
            Source=FROM_EMAIL,
            Destination={
                "ToAddresses": [TO_EMAIL]
            },
            Message={
                "Subject": {
                    "Data": subject
                },
                "Body": {
                    "Text": {
                        "Data": body
                    }
                }
            }
        )

    return {
        "statusCode": 200,
        "body": json.dumps("Email sent")
    }
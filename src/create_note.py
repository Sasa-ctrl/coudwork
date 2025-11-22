import json
import uuid
import boto3

table = boto3.resource("dynamodb").Table("Notes")

def lambda_handler(event, context):
    body = json.loads(event.get("body") or "{}")
    title = body.get("title")
    content = body.get("content")

    if not title or not content:
        return {
            "statusCode": 400,
            "body": json.dumps({"error": "Both 'title' and 'content' are required."})
        }

    note_id = str(uuid.uuid4())

    item = {
        "noteId": note_id,
        "title": title,
        "content": content
    }

    table.put_item(Item=item)

    return {
        "statusCode": 201,
        "body": json.dumps({"message": "Note created", "note": item})
    }

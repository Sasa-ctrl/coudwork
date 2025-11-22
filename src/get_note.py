import json
import boto3

table = boto3.resource("dynamodb").Table("Notes")

def lambda_handler(event, context):
    path_params = event.get("pathParameters") or {}
    note_id = path_params.get("noteId")
    if not note_id:
        return {"statusCode": 400, "body": "Missing path parameter 'noteId'"}

    result = table.get_item(Key={"noteId": note_id})

    if "Item" not in result:
        return {"statusCode": 404, "body": "Note not found"}

    return {"statusCode": 200, "body": json.dumps(result["Item"])}

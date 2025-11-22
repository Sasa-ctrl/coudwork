provider "aws" {
  region = "us-east-1"
}

resource "aws_dynamodb_table" "notes" {
  name           = "Notes"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "noteId"

  attribute {
    name = "noteId"
    type = "S"
  }
}

resource "aws_iam_role" "lambda_role" {
  name = "lambda_notes_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action    = "sts:AssumeRole",
      Effect    = "Allow",
      Principal = { Service = "lambda.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_dynamodb" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess"
}

resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
}

resource "aws_lambda_function" "create" {
  function_name = "createNote"
  handler       = "create_note.lambda_handler"
  runtime       = "python3.10"
  role          = aws_iam_role.lambda_role.arn
  filename      = "../src/create_note.zip"
  source_code_hash = filebase64sha256("../src/create_note.zip")
}

resource "aws_lambda_function" "get" {
  function_name = "getNote"
  handler       = "get_note.lambda_handler"
  runtime       = "python3.10"
  role          = aws_iam_role.lambda_role.arn
  filename      = "../src/get_note.zip"
  source_code_hash = filebase64sha256("../src/get_note.zip")
}

resource "aws_lambda_function" "delete" {
  function_name = "deleteNote"
  handler       = "delete_note.lambda_handler"
  runtime       = "python3.10"
  role          = aws_iam_role.lambda_role.arn
  filename      = "../src/delete_note.zip"
  source_code_hash = filebase64sha256("../src/delete_note.zip")
}

# Serverless Cloud Notes API (AWS Lambda + API Gateway + DynamoDB + Terraform)

This repository contains a small serverless Notes API you can deploy to AWS.
It's ready to be uploaded to GitHub as a portfolio project.

## Project structure

```
cloud-notes-api/
├── src/
│   ├── create_note.py
│   ├── get_note.py
│   ├── delete_note.py
│   ├── create_note.zip
│   ├── get_note.zip
│   ├── delete_note.zip
│   └── requirements.txt
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   └── versions.tf
├── tests/
│   └── sample_event.json
└── README.md
```

## How to use

1. Install required tools:
   - AWS CLI (configure with your credentials)
   - Terraform
   - Python 3.10

2. (Optional) Review and modify terraform/main.tf to add API Gateway resources and outputs.

3. Deploy (from the terraform directory):
   ```
   terraform init
   terraform apply
   ```

4. Test the Lambda functions locally by invoking with the sample event or using AWS Console.

## Notes
- The terraform config included is minimal and focuses on DynamoDB, IAM role and Lambda functions.
- API Gateway wiring is intentionally left for you to implement so you can learn how to integrate resources.
- Add GitHub Actions for CI/CD if you want to demonstrate automation.

## License
MIT

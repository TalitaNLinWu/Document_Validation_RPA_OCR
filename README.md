# Document Validation RPA with OCR

Prototype of an automated document-validation workflow built with n8n, Python, Tesseract OCR, PostgreSQL and Docker.

The solution monitors a local folder, processes newly added document images, extracts structured information with OCR, validates identification fields and registers processing results in a PostgreSQL database.

## Overview

Manual document validation can be repetitive, time-consuming and prone to human error.

This prototype automates part of the process by:

- detecting new document files;
- extracting text with Tesseract OCR;
- identifying relevant fields;
- validating document information;
- checking existing candidates;
- registering validation alerts;
- recording workflow errors.

## Architecture

```mermaid
flowchart LR
    A[Document added to folder] --> B[n8n File Trigger]
    B --> C[Python OCR Processor]
    C --> D[Tesseract OCR]
    D --> E[Field Extraction]
    E --> F[Document Validation]
    F --> G[Candidate Lookup]
    G --> H[PostgreSQL]
    F --> I[Validation Alert]
    B --> J[Global Error Handler]
    J --> H
```

## Technologies

- Python
- Tesseract OCR
- Pillow
- pytesseract
- JavaScript
- n8n
- PostgreSQL
- SQL
- Docker

## Extracted Information

The OCR processor attempts to extract:

- full name;
- CPF;
- sex;
- date of birth;
- nationality;
- place of birth;
- document expiry date;
- raw OCR text.

## Project Structure

```text
document-validation-rpa-ocr/
├── README.md
├── requirements.txt
├── .gitignore
├── src/
│   └── ocr_processor.py
├── sql/
│   └── schema.sql
└── workflows/
    ├── rpa_document_validation.json
    └── global_error_handler.json
```

## Workflow

The main n8n workflow performs the following steps:

1. Monitors a local folder for new files.
2. Sends each file to the Python OCR processor.
3. Uses Tesseract to extract the document text.
4. Parses fields such as name, CPF and date of birth.
5. Validates mandatory fields and document numbers.
6. Searches for an existing candidate in PostgreSQL.
7. Registers validation results and alerts.
8. Uses a global error handler to log workflow failures.

## Running the OCR Processor

Install the Python dependencies:

```bash
pip install -r requirements.txt
```

Tesseract OCR must also be installed on the operating system.

Run the processor by providing the path of an image:

```bash
python src/ocr_processor.py path/to/document-image.png
```

Example response:

```json
{
  "raw_text": "Text extracted from the document",
  "parsed": {
    "name": "Example Person",
    "cpf": "000.000.000-00",
    "sex": "F",
    "date_of_birth": "01/01/2000",
    "nationality": "BRASILEIRA",
    "place_of_birth": "SAO PAULO",
    "expiry_date": "01/01/2030"
  }
}
```

All information in this example is fictitious.

## Importing the n8n Workflows

Import the following files into n8n:

```text
workflows/global_error_handler.json
workflows/rpa_document_validation.json
```

After importing:

1. Configure a PostgreSQL credential.
2. Select the credential in the PostgreSQL nodes.
3. Verify the local upload-folder path.
4. Verify the Python and Tesseract paths.
5. Keep the workflow inactive until the local configuration has been tested.

## Database

The `sql/schema.sql` file contains the PostgreSQL database structure used by the prototype.

It includes tables for:

- candidates;
- documents;
- OCR results;
- validation rules;
- validations;
- integration logs;
- system logs;
- notification alerts.

The repository does not include real database records.

## Privacy and Security

This repository must not contain:

- real identity documents;
- real CPF or RG numbers;
- database passwords;
- n8n credentials;
- Gmail or API credentials;
- SQLite database files;
- execution logs containing personal information.

Only synthetic or anonymized data should be used for tests.

## Prototype Status

This project is a functional prototype created to demonstrate OCR processing, workflow automation, data validation and PostgreSQL integration.

Some nodes and environment configurations may require adjustments before the workflow can be executed on another computer.

The project is not intended to be used as a production identity-verification system.

## Limitations

- OCR accuracy depends on image quality and document layout.
- The parser is designed for specific Brazilian document formats.
- RG validation is simplified because rules can vary by state.
- PDF preprocessing is not currently implemented in the Python script.
- Production use would require authentication, encryption, auditing and LGPD controls.

## Future Improvements

- Add OpenCV image preprocessing.
- Support PDF documents.
- Add automated tests.
- Implement OCR confidence scores.
- Add duplicate-file detection.
- Add a validation dashboard.
- Store files in object storage.
- Add monitoring and processing metrics.

## Author

**Talita Niqian Lin Wu**

- GitHub: [TalitaNLinWu](https://github.com/TalitaNLinWu)
- LinkedIn: [Talita Niqian Lin Wu](https://www.linkedin.com/in/talita-niqian-lin-wu)
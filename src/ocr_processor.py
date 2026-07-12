import sys
import json
import re
from PIL import Image
import pytesseract


def parse_rg_text(raw_text: str) -> dict:
    parsed = {}

    # -----------------------------
    # 1) Nome
    # -----------------------------
    m = re.search(r'Nome\s*/\s*Name\s*\n([^\n]+)', raw_text, re.IGNORECASE)
    if m:
        parsed["name"] = m.group(1).strip()

    # -----------------------------
    # 2) CPF (só o número)
    # -----------------------------
    m = re.search(r'(\d{3}\.\d{3}\.\d{3}-\d{2})', raw_text)
    if m:
        parsed["cpf"] = m.group(1)

    # -----------------------------
    # 3) Sexo – letra logo após o CPF
    # -----------------------------
    m = re.search(r'\d{3}\.\d{3}\.\d{3}-\d{2}\s*([MF])', raw_text)
    if m:
        parsed["sex"] = m.group(1)

    # -----------------------------
    # 4) Data de nascimento + Nacionalidade
    # -----------------------------
    m = re.search(
        r'Data de Nascimento\s*/\s*Date of Birth[^\n]*\n'
        r'(\d{2}/\d{2}/\d{4})\s+([A-ZÁÂÃÉÊÍÓÔÕÚÜÇ ]+)',
        raw_text,
        re.IGNORECASE
    )
    if m:
        parsed["date_of_birth"] = m.group(1)
        parsed["nationality"] = m.group(2).strip()

    # -----------------------------
    # 5) Naturalidade + Data de validade
    # -----------------------------
    m = re.search(
        r'Naturalidade\s*/\s*Place of Birth[^\n]*\n(.+?)\s+(\d{2}/\d{2}/\d{4})',
        raw_text,
        re.IGNORECASE
    )
    if m:
        parsed["place_of_birth"] = m.group(1).strip()
        parsed["expiry_date"] = m.group(2)

    # -----------------------------
    # 6) Fallback para data de validade
    # -----------------------------
    if "expiry_date" not in parsed:
        m = re.search(
            r'Data de Validade[^\n]*\n.*?(\d{2}/\d{2}/\d{4})',
            raw_text,
            re.IGNORECASE | re.DOTALL
        )
        if m:
            parsed["expiry_date"] = m.group(1)

    return parsed


def main():
    if len(sys.argv) < 2:
        print(json.dumps({"error": "No file path provided"}))
        return

    file_path = sys.argv[1]

    try:
        # Lê a imagem
        image = Image.open(file_path)

        # OCR em português
        extracted_text = pytesseract.image_to_string(image, lang="por")

        # PARSER estruturado
        parsed = parse_rg_text(extracted_text)

        # Retorna tudo organizado
        print(json.dumps({
            "raw_text": extracted_text,
            "parsed": parsed
        }, ensure_ascii=False))

    except Exception as e:
        print(json.dumps({"error": str(e)}))


if __name__ == "__main__":
    main()

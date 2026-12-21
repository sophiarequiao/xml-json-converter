# XML to JSON Converter

## Description
A small and basic project that models a purchase order in several data formats and shows how to validate it and convert between them:

- XML validated with XSD schema
- XML to CSV with XSLT stylesheet
- JSON validated with a JSON Schema
- CML to JSON with a Node.js script

## Project Structure

| File | Purpose |
|:---:|:---:|
| `pedido.xml` | Sample purchase order in XML |
| `pedido.xsd` | XML Schema that validates `pedido.xml` |
| `pedido-csv.xsl` | XSLT stylesheet that converts the order to CSV |
| `pedido.json` | The same order in JSON |
| `pedido.schema.json` | JSON Schema that validates the order JSON |
| `validate.py` | Python script that validates a JSON file against the schema |
| `convert.js` | Node.js script that converts XML into JSON |

## Requirements
- Node.js
- Python 3 with the `jsonschema` package
- `xmllint` and `xsltproc` (included with macOS and most Linux distributions)

## Setup
 
```bash
git clone https://github.com/YOUR_USERNAME/xml-json-converter.git
cd xml-json-converter
 
npm install
python3 -m pip install jsonschema
```

## Usage
 
**1. Validate the XML against the XSD**
 
```bash
xmllint --noout --schema pedido.xsd pedido.xml
```
 
Expected output: `pedido.xml validates`.
 
**2. Convert the XML to CSV with XSLT**
 
```bash
xsltproc pedido-csv.xsl pedido.xml > pedido.csv
```
 
**3. Convert the XML to JSON with Node.js**
 
```bash
node convert.js
```
 
This writes `pedido-convertido.json`.
 
**4. Validate the JSON against the JSON Schema**
 
```bash
python3 validate.py
```
 
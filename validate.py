import json
from jsonschema import validate, FormatChecker

data= json.load(open("pedido.json"))
schema = json.load(open("pedido.schema.json"))

validate(data, schema, format_checker= FormatChecker())

print("Valid")
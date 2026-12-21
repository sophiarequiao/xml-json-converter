const fs = require("fs");
const { XMLParser } = require("fast-xml-parser")

const xml = fs.readFileSync("pedido.xml", "utf-8")

const parser = new XMLParser({
    ignoreAttributes: false,
    attributeNamePrefix: "@_",
    parseTagValue: false,
    isArray: (name)=> name==="linea",
});

const { pedido } = parser.parse(xml)

const resultado = {
    id: pedido["@_id"],
    fecha: pedido["@_fecha"],
    cliente: {
        nombre: pedido.cliente.nombre,
        nif: pedido.cliente.nif,
    },
    lineas: pedido.lineas.linea.map((l) =>({
        codigo: l.codigo,
        descripcion: l.descripcion,
        cantidad: Number(l.cantidad),
        precioUnitario: Number(l.cantidad),
    })),
    total: Number(pedido.total),
};

fs.writeFileSync("pedido-convertido.json", JSON.stringify(resultado,null,2));
console.log("Conversion completed")
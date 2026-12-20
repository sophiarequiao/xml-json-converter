<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="text" encoding="UTF-8"/>
    <xsl:template match="/pedido">
        <xsl:text>pedido,fecha,codigo,descripcion,cantidad,precioUnitario&#10;</xsl:text>
        <xsl:for-each select="lineas/linea">
            <xsl:value-of select="/pedido/@id"/><xsl:text>,</xsl:text>
            <xsl:value-of select="/pedido/@fecha"/><xsl:text>,</xsl:text>
            <xsl:value-of select="codigo"/><xsl:text>,</xsl:text>
            <xsl:value-of select="descripcion"/><xsl:text>,</xsl:text>
            <xsl:value-of select="cantidad"/><xsl:text>,</xsl:text>
            <xsl:value-of select="precioUnitario"/><xsl:text>&#10;</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
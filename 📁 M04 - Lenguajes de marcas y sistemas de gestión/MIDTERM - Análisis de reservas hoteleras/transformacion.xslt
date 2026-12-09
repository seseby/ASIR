<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="text" encoding="UTF-8"/>

    <xsl:template match="/">
        <xsl:text>ID_Reserva,Estado,Hotel,Ciudad,Pais_Hotel,Pais_Cliente,Fecha_Checkin,Noches,Regimen,Precio_Noche,Habitaciones_Ninos, categoria_estrellas&#10;</xsl:text>
        <xsl:for-each select="//reserva">
            <xsl:sort select="estancia/fecha_checkin"
                      data-type="text"
                      order="ascending"/>
            <xsl:if test="@estado != 'cancelada'">
                <xsl:value-of select="@id"/>
                <xsl:text>,</xsl:text>
                <xsl:value-of select="@estado"/>
                <xsl:text>,</xsl:text>
                <xsl:value-of select="hotel/nombre"/>
                <xsl:text>,</xsl:text>
                <xsl:value-of select="hotel/ciudad"/>
                <xsl:text>,</xsl:text>
                <xsl:value-of select="hotel/pais"/>
                <xsl:text>,</xsl:text>
                <xsl:value-of select="cliente/pais_origen"/>
                <xsl:text>,</xsl:text>
                <xsl:value-of select="estancia/fecha_checkin"/>
                <xsl:text>,</xsl:text>
                <xsl:value-of select="estancia/noches"/>
                <xsl:text>,</xsl:text>
                <xsl:choose>
                    <xsl:when test="habitacion/regimen = 'TI'">
                        <xsl:text>Todo Incluido</xsl:text>
                    </xsl:when>
                    <xsl:when test="habitacion/regimen = 'AD'">
                        <xsl:text>Alojamiento y Desayuno</xsl:text>
                    </xsl:when>
                    <xsl:when test="habitacion/regimen = 'MP'">
                        <xsl:text>Media Pensión</xsl:text>
                    </xsl:when>
                    <xsl:when test="habitacion/regimen = 'PC'">
                        <xsl:text>Pensión Completa</xsl:text>
                    </xsl:when>
                    <xsl:when test="habitacion/regimen = 'SA'">
                        <xsl:text>Solo Alojamiento</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="habitacion/regimen"/>
                    </xsl:otherwise>
                </xsl:choose>
                <xsl:text>,</xsl:text>
                <xsl:value-of select="habitacion/precio_noche"/>
                <xsl:text>,</xsl:text>
                <xsl:value-of select="estancia/personas/ninos"/>
                <xsl:text>,</xsl:text>
                <xsl:value-of select="hotel/categoria_estrellas"/>
                <xsl:text>&#10;</xsl:text>
            </xsl:if>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" doctype-system="about:legacy-compat" encoding="utf-8"/>
<!--Autor: Cristina Cólliga Velarde 
         Asignatura:LMGSI
         Unidad:UD 4
         Tarea: Tarea Evaluativa 02 - XSLT
         Fecha: 2025-12-09
-->
    
<!-- Plantilla principal -->
<xsl:template match="/jardinBotanico">
    <html lang="es">
        <head>
            <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
            <meta name="description" content="Listado plantas"/>
            <title>Plantas</title>
        </head>

        <body>
            <header>
                <img src="../img/logotipo.png" alt="Reservas" />
                 <a href="zonas.xml">Zonas</a>
                <a href="plantas.xml">Plantas</a>
                <a href="actividades.xml">Actividades</a>
             </header>

            <main id="jardinbotanico">
                <h1>PLANTAS</h1>

                <!-- Aplicamos la plantilla a cada planta -->
                <xsl:apply-templates select="plantas/planta"/>

            </main>

            <footer>
                <address>&#169; Desarrollado por info@birt.eus</address>
            </footer>
        </body>
    </html>
</xsl:template>


<!-- Plantilla para cada planta -->
<xsl:template match="planta">

    <article class="articulo">

        <!-- Imagen principal -->
        <!--Versión larga donde usando xsl:attribute construímos el atributo entero
            <img class="imagen">
            <xsl:attribute name="src">
                <xsl:text>../img/</xsl:text>
                    <xsl:value-of select="@foto"/>
            </xsl:attribute>
        </img>-->
        <img class="imagen" src="../img/{@foto}"/>
        
        <!-- Nombre común con enlace a Wikipedia -->
        <h2>
            <a target="_blank">
                <xsl:attribute name="href">
                    <xsl:text>https://es.wikipedia.org/wiki/</xsl:text>
                    <xsl:value-of select="@familia"/>
                </xsl:attribute>

                <xsl:value-of select="nombreComun"/>
            </a>
        </h2>

        <!-- Luminosidad -->
        <h3>
            <xsl:value-of select="luminosidad"/>
        </h3>
            
        <!-- Icono de luminosidad alta -->
        <xsl:if test="luminosidad='Alta'">
            <img src="../img/Alta.png" class="alta-icono"/>
        </xsl:if>

    </article>

</xsl:template>

</xsl:stylesheet>
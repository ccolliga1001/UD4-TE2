<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" doctype-system="about:legacy-compat" encoding="utf-8"/>
<!--Autor: Cristina Cólliga Velarde 
         Asignatura:LMGSI
         Unidad:UD 4
         Tarea: Tarea Evaluativa 02 - XSLT
         Fecha: 2025-12-09
 -->
    
<!-- Plantilla principal-->    
<xsl:template match="/jardinBotanico">
    <html lang="es">
        <head>
            <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
            <meta name="description" content="Listado de Zonas" />
            <title>Zonas</title>
        </head>
                
        <body>
            <header>
                <img src="../img/logotipo.png" alt="Reservas" />
                <a href="zonas.xml">Zonas</a>
                <a href="plantas.xml">Plantas</a>
                <a href="actividades.xml">Actividades</a>
            </header>

            <main>
                <h1>ZONAS</h1>
                    <table>
                        <tr>
                            <th>ZONA</th>
                            <th>Ubicación</th>
                            <th>Horario</th>
                        </tr>

                        <!-- Aplicamos la plantilla zona con filtro de horario (zonas con horario igual o anterior a las 10:00) -->
                        <xsl:apply-templates select="zonas/zona[number (substring-before(horarioapertura, ':')) &lt;= 10]"/>
                    </table>
            </main>

            <footer>
                <address>&#169; Desarrollado por info@birt.eus</address>
            </footer>
        </body> 
    </html>
</xsl:template>

<!-- Plantilla para cada zona -->
<xsl:template match="zona">
    <tr>
            <!-- Columna NOMBRE -->
            <td><xsl:value-of select="nombre"/></td>

            <!-- Columna UBICACIÓN "Exterior" en azul-->
            <xsl:choose>
                <xsl:when test="contains(ubicacion, 'Exterior')">
                    <td class="azul"><xsl:value-of select="ubicacion"/></td>   
                </xsl:when>
                <xsl:otherwise>
                    <td><xsl:value-of select="ubicacion"/></td>
                </xsl:otherwise>
            </xsl:choose>

            <!-- Columna HORARIO -->
            <td><xsl:value-of select="horarioapertura"/>-<xsl:value-of select="horariocierre"/></td>     
    </tr>
</xsl:template>

</xsl:stylesheet>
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
          <link href="../css/estilo.css" rel="stylesheet" type="text/css"/>
          <meta name="description" content="Listado actividades"/>
          <title>Actividades</title>
      </head>

      <body>
          <header>
              <img src="../img/logotipo.png" alt="Reservas"/>
              <a href="zonas.xml">Zonas</a>
              <a href="plantas.xml">Plantas</a>
              <a href="actividades.xml">Actividades</a>
          </header>

          <main>
          <!-- VARIABLE: mes a mostrar -->
          <xsl:variable name="mesSeleccionado" select="'11'"/>
              <h1>Actividades del mes <xsl:value-of select="$mesSeleccionado"/></h1>
                    
                  <!-- Aplicar plantillas SOLO a las actividades del mes -->
                  <xsl:apply-templates select="actividades/actividad[substring(fechaHora,6,2) = $mesSeleccionado]">
                        <xsl:sort select="fechaHora" data-type="text" order="ascending"/>
                  </xsl:apply-templates>

          </main>

          <footer>
              <address>&#169; Desarrollado por info@birt.eus</address>
          </footer>
      </body>
  </html>
</xsl:template>


    <!-- Plantilla para cada actividad -->
    <xsl:template match="actividad">

        <article class="actividades">

            <!-- Título + número de responsables -->
            <h4>
                <xsl:value-of select="titulo"/> - <xsl:value-of select="count(responsables/responsable)"/>
                <xsl:text> Responsables</xsl:text>
                <!-- Si quisiésemos que en singular dijera "responsable" y en plurarl "responsables"
                <xsl:if test="count(responsables/responsable) &gt; 1">s</xsl:if>-->
            </h4>

            <!-- Fecha -->
            <h2>
                Fecha:
                <!-- Substring coge sólo una parte de la cadena de texto (la que específiquemos entre paréntesis)-->
                <xsl:value-of select="substring(fechaHora,1,10)"/>
            </h2>

            <!-- Hora -->
            <h2>
                Hora:
                <xsl:value-of select="substring(fechaHora,12,5)"/>
            </h2>

            <!-- Lugar -->
            <h2>
                Lugar:
                <xsl:value-of select="@sala"/>
            </h2>

            <!-- Responsables -->
            <ul>
                <xsl:apply-templates select="responsables/responsable"/>
            </ul>

        </article>

    </xsl:template>


    <!-- Plantilla para cada responsable -->
    <xsl:template match="responsable">
        <li>
            <xsl:value-of select="nomresponsable"/> -
            <xsl:value-of select="email"/>
        </li>
    </xsl:template>


</xsl:stylesheet>
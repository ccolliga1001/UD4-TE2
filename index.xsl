<?xml version="1.0" encoding="UTF-8"?>
<!--Autor: Cristina Cólliga Velarde 
					Asignatura:LMGSI
					Unidad:UD 4
					Tarea: Tarea Evaluativa 02 - XSLT
					Fecha: 2025-12-09
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html" doctype-system="about:legacy-compat" encoding="utf-8"/>
<xsl:template match="/jardinBotanico">

<html lang="es">

	<head>
		<link href="./css/estilo.css" rel="stylesheet" type="text/css" />
		<meta name="description" content="Página principal" />
		<title>titulo de la web</title>
	</head>

	<body>
		<header>
			<img src= "./img/logotipo.png" alt= "Reservas" />
			<a href="web/zonas.xml">Zonas</a>
			<a href="web/plantas.xml">Plantas</a>
			<a href="web/actividades.xml">Actividades</a>
		</header>
		
		<main>
			<h1 class="principal">TRABAJANDO CON PLANTILLAS XSLT</h1>
		</main>

		<footer>
			<address>&#169; Desarrollado por info@birt.eus</address>
		</footer>
	</body>
</html>
</xsl:template>
</xsl:stylesheet>
<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="2.0">
    <xsl:template match="/">
        <html>
            <head>
                <title>Meteo</title>
            </head>
            <body>
                <xsl:for-each select="meteo/mesure[@date='2025-11-12']">
                    <ul>
                        <li>Date mesure : <xsl:value-of select="@date" /></li>
                    </ul>
                    <table witdth="90%" border="1">
                        <tr>
                            <th>Ville</th>
                            <th>Températeur</th>
                       
                        </tr>
                        <xsl:for-each select="ville">
                            <tbody>
                                <td><xsl:value-of select="@nom"/></td>
                                <td><xsl:value-of select="@tempeurature"/></td>
                            </tbody>
                        </xsl:for-each>
                        <tr>
                            <td>Nombre de ville </td>
                            <td><xsl:value-of select="count(ville)"/></td>
                        </tr>
                        <tr>
                           <td>Temperature Moyeene</td>
                            <td><xsl:value-of select="avg(ville/@tempeurature)"/></td>
                        </tr>
                    </table>
                </xsl:for-each>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="2.0">
    <xsl:template match="/">
        <svg xmlns="http://www.w3.org/2000/svg" width="100%">
            <line x1="100" y1="100" x2="100" y2="600" stroke="blue" stroke-width="2"></line>
            <line x1="100" y1="600" x2="1200" y2="600" stroke="blue" stroke-width="2"></line>
            <xsl:for-each select="meteo/mesure[@date='2025-11-11']/ville">
                <xsl:variable name="pos" select="position()*110"/>
                <xsl:variable name="temp" select="@tempeurature*10"/>
                <text stroke="blue" x="{$pos}" y="630">
                    <xsl:value-of select="@nom"/>
                </text>
                <rect width="20" height="{$temp}" stroke="blue" fill="orange" x="{$pos}" y="{600 -$temp}">
                    <!--  <animate attributeName="height" dur="3" from="0" to="{$temp}"></animate> -->
                    <!-- <animate attributeName="y" dur="3" from="600" to="{600-$temp}"></animate> -->
                    <animate attributeName="height" dur="3" values="0;{$temp};0" repeatCount="indefinite"></animate>
                    <animate attributeName="y" dur="3" from="600" values="600;{600-$temp};600" repeatCount="indefinite"></animate>
                </rect>
                <text x="{$pos}" y="{600-$temp -10}">
                    <xsl:value-of select="@tempeurature"/>
                </text>
            </xsl:for-each>
        </svg>
    </xsl:template>
</xsl:stylesheet>
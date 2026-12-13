<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="2.0">
    <xsl:template match="/">
        <html>
            <head>
                <title>Operateur</title>
            </head>
            <body>
                <h2>Liste des clients</h2>
                <ul>
                    <xsl:for-each select="operateur/client">
                        <li>Nom Client: <xsl:value-of select="@nom"></xsl:value-of></li>
                        <li>Addresse: <xsl:value-of select="addresse"/></li>
                        <table border="1" width="90%">
                            <thead>
                                <th>Num</th>
                                <th>Type</th>
                                <th>Date</th>
                                <th>Total factures</th>
                            </thead>
                            <tbody>
                                <xsl:for-each select="abonnement">
                                    <tr>
                                        <td><xsl:value-of select="@numero"/></td>
                                        <td><xsl:value-of select="@type"/></td>
                                        <td><xsl:value-of select="@dateAb"/></td>
                                        <td><xsl:value-of select="sum(facture/@montant)"/></td>
                                    </tr>
                                </xsl:for-each>
                                <tr>
                                    <td colspan="3">Nombre d'abonnement</td>
                                    <td><xsl:value-of select="count(abonnement)"/></td>
                                </tr>
                                <!--<tr>
                                    <td colspan="3">Nombre des factures</td>
                                    <td><xsl:value-of select="count(abonnement/facture)"/></td>
                                </tr> -->
                                
                            </tbody>
                        </table>
                    </xsl:for-each>
                    <br/>
                    <li>Nombre des client : <xsl:value-of select="count(operateur/client)"/></li>
                    <li>Nobre d'abonnements total: <xsl:value-of select="count(operateur/client/abonnement)"/></li>
                    <li>Total des factures: <xsl:value-of select="sum(operateur/client/abonnement/facture/@montant)"/></li>
                    <li>Total Les factures non réglée: <xsl:value-of select="sum(//facture[@regle='NON']/@montant)"/></li>
                    <li>Moyenne des factures : <xsl:value-of select="avg(//facture[@regle='NON']/@montant)"/></li>
                </ul>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
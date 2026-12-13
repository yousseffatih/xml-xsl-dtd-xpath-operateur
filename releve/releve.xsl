
<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">

        <html>
        <head>
            <title>Relevé bancaire</title>

            <style>
                body {
                    font-family: Arial;
                    margin: 30px;
                    background: #f4f4f4;
                }

                h1, h2 {
                    text-align: center;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                    background: white;
                }

                th, td {
                    border: 1px solid #ccc;
                    padding: 10px;
                    text-align: center;
                }

                th {
                    background: #2874A6;
                    color: white;
                }

                .credit {
                    color: green;
                }

                .debit {
                    color: red;
                }

                .totaux {
                    margin-top: 25px;
                    padding: 15px;
                    background: white;
                }
            </style>

        </head>

        <body>

            <h1>Relevé bancaire</h1>

            <h2>Informations du compte</h2>

            <p>
                <strong>RIB :</strong>
                <xsl:value-of select="releve/@RIB"/>
            </p>

            <p>
                <strong>Date du relevé :</strong>
                <xsl:value-of select="releve/dateReleve"/>
            </p>

            <p>
                <strong>Solde :</strong>
                <xsl:value-of select="releve/solde"/>
            </p>

            <h2>Liste des opérations</h2>

            <table>

                <tr>
                    <th>Type</th>
                    <th>Date</th>
                    <th>Montant</th>
                    <th>Description</th>
                </tr>

                <xsl:for-each select="releve/operations/operation">

                    <tr>

                        <td>
                            <xsl:value-of select="@type"/>
                        </td>

                        <td>
                            <xsl:value-of select="@date"/>
                        </td>

                        <td>
                            <xsl:value-of select="@montant"/>
                        </td>

                        <td>
                            <xsl:value-of select="@description"/>
                        </td>

                    </tr>

                </xsl:for-each>

            </table>

            <div class="totaux">

                <h2>Récapitulatif des opérations</h2>

                <p class="credit">
                    <strong>Total des crédits :</strong>

                    <xsl:value-of
                        select="sum(releve/operations/operation[@type='CREDIT']/@montant)"/>
                </p>

                <p class="debit">
                    <strong>Total des débits :</strong>

                    <xsl:value-of
                        select="sum(releve/operations/operation[@type='DEBIT']/@montant)"/>
                </p>

            </div>

        </body>
        </html>

    </xsl:template>

</xsl:stylesheet>

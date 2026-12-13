
<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">

        <html>

        <head>

            <title>Opérations CREDIT</title>

            <style>

                body {
                    font-family: Arial;
                    margin: 30px;
                    background: #f4f4f4;
                }

                h1 {
                    text-align: center;
                    color: green;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                    background: white;
                }

                th, td {
                    border: 1px solid #ccc;
                    padding: 12px;
                    text-align: center;
                }

                th {
                    background: green;
                    color: white;
                }

            </style>

        </head>

        <body>

            <h1>Liste des opérations CREDIT</h1>

            <table>

                <tr>
                    <th>Type</th>
                    <th>Date</th>
                    <th>Montant</th>
                    <th>Description</th>
                </tr>

                <xsl:for-each
                    select="releve/operations/operation[@type='CREDIT']">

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

        </body>

        </html>

    </xsl:template>

</xsl:stylesheet>

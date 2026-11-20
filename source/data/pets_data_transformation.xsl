<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="ca">
            <head>
                <meta charset="UTF-8"/>
                <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
                <title>Fitxes de mascotes | Protectora</title>
                <link rel="stylesheet" href="../style/style.css"/>
            </head>
                <body>
                    <input type="radio" name="language" id="lang-ca" class="lang-input" checked="checked"/>
                    <input type="radio" name="language" id="lang-es" class="lang-input"/>
                    <input type="radio" name="language" id="lang-en" class="lang-input"/>

                    <header>
                        <div class="header-text">
                            <h1>PROTECTORA NOUS COLLS</h1>
                            <h2>
                                <span class="lang-ca">Una nova vida pels animals</span>
                                <span class="lang-es">Una nueva vida para los animales</span>
                                <span class="lang-en">A new life for animals</span>
                            </h2>
                            <nav>
                                <span class="header_options">
                                    <a href="../index.html">
                                        <span class="lang-ca">Inici</span>
                                        <span class="lang-es">Inicio</span>
                                        <span class="lang-en">Home</span>
                                    </a>
                                </span>
                                <span class="header_options">
                                    <a href="../pages/adopting.html">
                                        <span class="lang-ca">Adopta</span>
                                        <span class="lang-es">Adopta</span>
                                        <span class="lang-en">Adopt</span>
                                    </a>
                                </span>
                                <span class="header_options">
                                    <a href="../pages/stories.html">
                                        <span class="lang-ca">Històries d'èxit</span>
                                        <span class="lang-es">Historias de éxito</span>
                                        <span class="lang-en">Success stories</span>
                                    </a>
                                </span>
                                <span class="header_options">
                                    <a href="pets_data_content.xml">
                                        <span class="lang-ca">Fitxes de mascotes</span>
                                        <span class="lang-es">Fichas de mascotas</span>
                                        <span class="lang-en">Pet profiles</span>
                                    </a>
                                </span>
                            </nav>
                        </div>
                        
                        <div class="lang-switch">
                            <label for="lang-ca" class="lang-btn">CAT</label>
                            <label for="lang-es" class="lang-btn">ESP</label>
                            <label for="lang-en" class="lang-btn">ENG</label>
                        </div>

                        <img src="../assets/logo-nous_colls.png" alt="Nous Colls" class="header-logo"/>
                    </header>

                    <main>
                        <h1>
                            <span class="lang-ca">Mascotes al nostre centre</span>
                            <span class="lang-es">Mascotas en nuestro centro</span>
                            <span class="lang-en">Pets at our center</span>
                        </h1>
                        <xsl:apply-templates select="pets-data/pet"/>
                        <div class="solo-card">
                            <p>
                                <span class="lang-ca">Aquesta pàgina encara està en construcció; pots sol·licitar el llistat actual de tots els animals que resideixen al centre perquè t'arribi per correu o visitar el centre per veure'ls allà mateix. Gràcies per la comprensió!</span>
                                <span class="lang-es">Esta página todavía está en construcción; puedes solicitar el listado actual de todos los animales que residen en el centro para que te llegue por correo o visitar el centro para verlos allí mismo. ¡Gracias por la comprensión!</span>
                                <span class="lang-en">This page is still under construction; you can request a current list of all the animals residing at the center to be sent to you by email, or you can visit the center to see them in person. Thank you for your understanding!</span>
                            </p>
                        </div>
                    </main>

                    <footer>
                        <p>~G0n4, Pedro González Navarro, Nous Colls ©</p>
                    </footer>
                </body>
        </html>
    </xsl:template>

    <xsl:template match="pet">
        <div class="pet-card">
            <div>
                <img class="pet-photo">
                    <xsl:attribute name="src">
                        <xsl:text>../assets/</xsl:text>
                        <xsl:value-of select="pet-data/photo"/>
                    </xsl:attribute>
                    <xsl:attribute name="alt">
                        <xsl:value-of select="pet-data/pet-name"/>
                    </xsl:attribute>
                </img>
            </div>
            <div>
                <xsl:apply-templates select="pet-data"/>
                <xsl:apply-templates select="owner"/>
                <xsl:apply-templates select="vaccinations"/>
                <xsl:apply-templates select="visits"/>
            </div>
        </div>
    </xsl:template>

    <xsl:template match="pet-data">
        <h2>
            <xsl:value-of select="pet-name"/>
            <xsl:choose>
                <xsl:when test="pedigree = 'true'">
                    <span class="badge badge-yes">Pedigree</span>
                </xsl:when>
                <xsl:otherwise>
                    <span class="badge badge-no">Sense pedigree</span>
                </xsl:otherwise>
            </xsl:choose>
        </h2>
        <table>
            <tr><th>ID</th><td><xsl:value-of select="@id"/></td></tr>
            <tr><th>Xip</th><td><xsl:value-of select="chip"/></td></tr>
            <tr><th>Sexe</th><td><xsl:value-of select="@sex"/></td></tr>
            <tr><th>Pèl</th><td><xsl:value-of select="@hair"/></td></tr>
            <tr><th>Data de naixement</th><td><xsl:value-of select="birthday"/></td></tr>
            <tr><th>Pes (kg)</th><td><xsl:value-of select="weight"/></td></tr>
            <xsl:if test="color">
                <tr><th>Color</th><td><xsl:value-of select="color"/></td></tr>
            </xsl:if>
        </table>
    </xsl:template>

    <xsl:template match="owner">
        <div class="section-title">Propietari</div>
        <table>
            <tr>
                <th>Nom</th>
                <td>
                    <xsl:value-of select="owner-name"/>
                    <xsl:text> </xsl:text>
                    <xsl:value-of select="surname1"/>
                    <xsl:if test="surname2">
                        <xsl:text> </xsl:text>
                        <xsl:value-of select="surname2"/>
                    </xsl:if>
                </td>
            </tr>
            <tr><th>Adreça</th><td><xsl:value-of select="address"/></td></tr>
            <tr><th>Email</th><td><xsl:value-of select="email"/></td></tr>
            <tr>
                <th>Telèfons</th>
                <td>
                    <ul>
                        <xsl:for-each select="phones/phone">
                            <li><xsl:value-of select="."/></li>
                        </xsl:for-each>
                    </ul>
                </td>
            </tr>
        </table>
    </xsl:template>

    <xsl:template match="vaccinations">
        <div class="section-title">Vacunes</div>
        <xsl:choose>
            <xsl:when test="vaccination">
                <table>
                    <tr>
                        <th>Vacuna</th><th>Laboratori</th>
                        <th>Data</th><th>Propera dosi</th>
                    </tr>
                    <xsl:for-each select="vaccination">
                        <tr>
                            <td><xsl:value-of select="vaccine-name"/></td>
                            <td>
                                <xsl:choose>
                                    <xsl:when test="@lab">
                                        <xsl:value-of select="@lab"/>
                                    </xsl:when>
                                    <xsl:otherwise>—</xsl:otherwise>
                                </xsl:choose>
                            </td>
                            <td><xsl:value-of select="admin-date"/></td>
                            <td><xsl:value-of select="next-admin-date"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
            </xsl:when>
            <xsl:otherwise>
                <p>No té vacunes registrades.</p>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template match="visits">
        <div class="section-title">Visites</div>
        <xsl:choose>
            <xsl:when test="visit">
                <xsl:for-each select="visit">
                    <div class="visit-block">
                        <div>
                            <span class="label">Data:</span>
                            <xsl:value-of select="date"/>
                            <span class="visit-id">(ID: <xsl:value-of select="@id"/>)</span>
                        </div>
                        <div>
                            <span class="label">Motiu:</span>
                            <xsl:value-of select="reason"/>
                        </div>
                        <div>
                            <span class="label">Diagnòstic:</span>
                            <xsl:value-of select="diagnosis-treatment"/>
                        </div>
                        <div>
                            <span class="label">Alta:</span>
                            <xsl:choose>
                                <xsl:when test="discharge-date">
                                    <xsl:value-of select="discharge-date"/>
                                </xsl:when>
                                <xsl:otherwise>Pendent</xsl:otherwise>
                            </xsl:choose>
                        </div>
                    </div>
                </xsl:for-each>
            </xsl:when>
            <xsl:otherwise>
                <p>No té visites registrades.</p>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

</xsl:stylesheet>
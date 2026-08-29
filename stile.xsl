<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="tei">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- Template principale -->
    <xsl:template match="tei:TEI">
        <html>
            <head>
                <meta charset="utf-8"/>
                <title>Edizione digitale de "La Rassegna Settimanale"</title>
                <link rel="stylesheet" href="style.css" type="text/css"/>
                <script type="text/javascript" src="script.js"></script>
            </head>
            <body>
                <!-- Header con titoli e metadati -->
                <div class="header">
                    <h1>
                        <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title[1]"/>
                    </h1>
                    <h2>
                        <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title[@type='sub']"/>
                    </h2>
                    <p class="curatore">
                        <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:respStmt/tei:resp"/>
                        <xsl:text> </xsl:text>
                        <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:respStmt/tei:name"/>
                    </p>
                    <p class="pubblicazione">
                        <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:publicationStmt/tei:publisher"/>
                        <xsl:text>, </xsl:text>
                        <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:publicationStmt/tei:date"/>
                    </p>
                </div>

                <!-- Barra di navigazione -->
                <div class="navbar">
                    <a href="#metadati"><h4>Metadati bibliografici</h4></a>
                    <a href="#articolo1"><h4>Articolo 1</h4></a>
                    <a href="#articolo2"><h4>Articolo 2</h4></a>
                    <a href="#bibliografia"><h4>Bibliografia</h4></a>
                    <a href="#notizie"><h4>Notizie</h4></a>
                    <a href="#facsimili"><h4>Facsimili</h4></a>
                </div>

                <!-- Metadati bibliografici -->
                <div id="metadati" class="section">
                    <h3>Metadati bibliografici</h3>
                    <ul>
                        <li><strong>Titolo della rivista: </strong>La Rassegna Settimanale</li>
                        <li><strong>Volume: </strong>8</li>
                        <li><strong>Fascicoli: </strong>206, 208</li>
                        <li><strong>Data di pubblicazione: </strong>1881</li>
                    </ul>
                </div>
    
                <!-- Articolo 1 -->
                <div id="articolo1" class="section">
                    <h3>Articolo 1</h3>
                    <h3 class="titolo-articolo">La villa, la casa e le statue di Ovidio in Sulmona</h3>
                    <xsl:for-each select="tei:text/tei:body/tei:div[starts-with(@type, 'articolo1')]/tei:p">                        
                    <xsl:apply-templates select="."/>
                    </xsl:for-each>
                </div>

                <!-- Articolo 2 -->
                <div id="articolo2" class="section">
                    <h3>Articolo 2</h3>
                    <h3 class="titolo-articolo">Romanzi e novelle</h3>
                    <xsl:for-each select="tei:text/tei:body/tei:div[starts-with(@type, 'articolo2')]/tei:p">
                        <xsl:apply-templates select="."/>
                    </xsl:for-each>
                </div>

                <!-- Bibliografia -->
                <div id="bibliografia" class="section">
                    <h3>Bibliografia</h3>
                    <xsl:for-each select="tei:text/tei:body/tei:div[starts-with(@type, 'biblio')]/tei:p">
                        <xsl:apply-templates select="."/>
                    </xsl:for-each>
                </div>

                <!-- Notizie -->
                <div id="notizie" class="section">
                    <h3>Notizie</h3>
                    <xsl:for-each select="tei:text/tei:body/tei:div[@type = 'notizie']/tei:p">
                        <xsl:apply-templates select="."/>
                    </xsl:for-each>
                </div>
                
                <!-- Facsimili -->
                <div id="facsimili" class="section">
                    <h3>Facsimili</h3>
                    <div class="gallery">
                        <div class="image-container">
                            <img src="images/pag1.jpg" alt="Immagine della pagina" onclick="apriImmagine('images/pag1.jpg', 'Pagina: pag1')"/>
                            <p class="caption">Articolo 1, pagina 411</p>
                        </div>
                        <div class="image-container">
                            <img src="images/pag2.jpg" alt="Immagine della pagina" onclick="apriImmagine('images/pag2.jpg', 'Pagina: pag2')"/>
                            <p class="caption">Articolo 1 e Articolo 2, pagina 412</p>
                        </div>
                        <div class="image-container">
                            <img src="images/pag3.jpg" alt="Immagine della pagina" onclick="apriImmagine('images/pag3.jpg', 'Pagina: pag3')"/>
                            <p class="caption">Articolo 2, pagina 413</p>
                        </div>
                        <div class="image-container">
                            <img src="images/pag4.jpg" alt="Immagine della pagina" onclick="apriImmagine('images/pag4.jpg', 'Pagina: pag4')"/>
                            <p class="caption">Articolo 2, pagina 414</p>
                        </div>
                        <div class="image-container">
                            <img src="images/biblio1.jpg" alt="Immagine della pagina" onclick="apriImmagine('images/biblio1.jpg', 'Pagina: biblio1')"/>
                            <p class="caption">Bibliografia, pagina 383</p>
                        </div>
                        <div class="image-container">
                            <img src="images/biblio2.jpg" alt="Immagine della pagina" onclick="apriImmagine('images/biblio2.jpg', 'Pagina: biblio2')"/>
                            <p class="caption">Bibliografia, pagina 384</p>
                        </div>
                        <div class="image-container">
                            <img src="images/notizie.jpg" alt="Immagine della pagina" onclick="apriImmagine('images/notizie.jpg', 'Pagina: notizie')"/>
                            <p class="caption">Notizie, pagina 384</p>
                        </div>
                    </div>
                </div>
            </body>
        </html>
    </xsl:template>

    <!-- Paragrafi con gestione degli elementi inline -->
    <xsl:template match="tei:p">
        <p>
            <xsl:apply-templates select="node()"/>
        </p>
    </xsl:template>

    <!-- Elementi inline comuni -->
    
    <!-- Titoli con attributi specifici -->
    <xsl:template match="tei:title[@level='a']">
        <em class="titolo-articolo"><xsl:apply-templates/></em>
    </xsl:template>
    
    <xsl:template match="tei:title[@level='m']">
        <cite class="libro"><xsl:apply-templates/></cite>
    </xsl:template>
    
    <xsl:template match="tei:title[@level='j']">
        <span class="rivista"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:title[@type='sub']">
        <span class="sottotitolo"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:title">
        <em><xsl:apply-templates/></em>
    </xsl:template>
    
    <!-- Nomi di persona con attributi -->
    <xsl:template match="tei:persName[@type='pseudonym']">
        <span class="pseudonimo"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:persName[@type='character']">
        <span class="personaggio"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:persName[@type='epithet']">
        <span class="epiteto"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:persName">
        <span class="persona"><xsl:apply-templates/></span>
    </xsl:template>
    
    <!-- Nomi di luogo -->
    <xsl:template match="tei:placeName">
        <span class="luogo"><xsl:apply-templates/></span>
    </xsl:template>
    
    <!-- Nomi geografici -->
    <xsl:template match="tei:geogName">
        <span class="luogo"><xsl:apply-templates/></span>
    </xsl:template>
    
    <!-- Citazioni -->
    <xsl:template match="tei:quote">
        <q><xsl:apply-templates/></q>
    </xsl:template>
    
    <!-- Parole straniere -->
    <xsl:template match="tei:foreign">
        <i><xsl:apply-templates/></i>
    </xsl:template>
    
    <!-- Termini con attributi -->
    <xsl:template match="tei:term[@type='tema']">
        <span class="tema"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:term[@type='corrente']">
        <span class="corrente-letteraria"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:term">
        <span class="termine"><xsl:apply-templates/></span>
    </xsl:template>
    
    <!-- Date con attributi -->
    <xsl:template match="tei:date[@from]">
        <span class="data-intervallo"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:date[@when]">
        <span class="data"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:date">
        <span class="data"><xsl:apply-templates/></span>
    </xsl:template>
    
    <!-- Parole menzionate/citate -->
    <xsl:template match="tei:mentioned">
        <span class="citazione"><xsl:apply-templates/></span>
    </xsl:template>
    
    <!-- Organizzazioni -->
    <xsl:template match="tei:orgName">
        <span class="organizzazione"><xsl:apply-templates/></span>
    </xsl:template>
    
    <!-- Editori -->
    <xsl:template match="tei:publisher">
        <span class="editore"><xsl:apply-templates/></span>
    </xsl:template>
    
    <!-- Riferimenti bibliografici -->
    <xsl:template match="tei:bibl">
        <span class="bibliografia"><xsl:apply-templates/></span>
    </xsl:template>
    
    <!-- Nomi aggiuntivi (epiteti, soprannomi) -->
    <xsl:template match="tei:addName">
        <span class="aggiunta"><xsl:apply-templates/></span>
    </xsl:template>
    
    <!-- Nomi di persona con ruolo -->
    <xsl:template match="tei:persName/tei:addName">
        <span class="soprannome"><xsl:apply-templates/></span>
    </xsl:template>

    <xsl:template match="tei:lb">
        <br/>
    </xsl:template>

    <!-- Default per qualsiasi altro elemento: stampa il contenuto testuale -->
    <xsl:template match="*">
        <xsl:apply-templates/>
    </xsl:template>

    <!-- Facsimili -->
    <xsl:template match="tei:facsimile">
        <div class="gallery">
            <xsl:for-each select="tei:surface">
                <div class="image-container">
                    <xsl:variable name="imgUrl" select="tei:graphic/@url"/>
                    <img src="{$imgUrl}" alt="Immagine della pagina" width="80%"/>
                    <p class="caption">
                        <xsl:text>Pagina: </xsl:text>
                        <xsl:value-of select="@xml:id"/>
                    </p>
                </div>
            </xsl:for-each>
        </div>
    </xsl:template>

    <!-- Gestione di testo semplice per nodi che non hanno template specifico -->
    <xsl:template match="text()">
        <xsl:value-of select="."/>
    </xsl:template>
</xsl:stylesheet>
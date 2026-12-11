<?xml version="1.0" encoding="UTF-8"?>
<!-- The PDF of the syllabus: PreTeXt's own LaTeX conversion, plus the     -->
<!-- session map.                                                          -->
<!--                                                                       -->
<!-- The map is an ordinary list in source/grading.ptx (xml:id             -->
<!-- "session-map", with the paragraph "session-map-hub" above it). The    -->
<!-- two templates below draw that list as a map: a circle for the title,  -->
<!-- a colored bar for each chapter, a box for each session, in two        -->
<!-- columns. The text and the links are the ones of the list, so the list -->
<!-- is the only place to edit. The website draws the same list with       -->
<!-- assets/custom.css ("Session map").                                    -->
<!--                                                                       -->
<!-- What the templates go by: map-ch-N is a chapter, map-s-N a session,   -->
<!-- map-exam-N an exam, map-off-N a day without new topics, map-app-N an  -->
<!-- application. In a session, the first paragraph is the heading and     -->
<!-- every other paragraph is one topic. project.ptx names this file for   -->
<!-- the print target and loads the package multicol.                      -->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:import href="./core/pretext-latex.xsl"/>

<!-- The title of the map, in a circle -->
<xsl:template match="p[@xml:id='session-map-hub']">
    <!-- the map starts a page: in the space left on a page it would be cut after a few sessions -->
    <xsl:text>\clearpage&#xa;</xsl:text>
    <xsl:text>\begin{center}\begin{tikzpicture}&#xa;</xsl:text>
    <xsl:text>\node[circle, fill={rgb,255:red,94;green,1;blue,28}, text=white, align=center, inner sep=5pt, text width=3.1cm]&#xa;</xsl:text>
    <xsl:text>{{\large\bfseries </xsl:text>
    <xsl:apply-templates select="alert/node()"/>
    <xsl:text>\par}\vspace{3pt}{\small\itshape </xsl:text>
    <xsl:apply-templates select="em/node()"/>
    <xsl:text>\par}};&#xa;</xsl:text>
    <xsl:text>\end{tikzpicture}\end{center}&#xa;</xsl:text>
</xsl:template>

<!-- The map -->
<xsl:template match="ul[@xml:id='session-map']">
    <xsl:text>\par\begingroup&#xa;</xsl:text>
    <!-- the colors of the notes: a chapter color, its dark tone for text, its pale tone for boxes -->
    <xsl:text>\definecolor{mapolive}{HTML}{4A5D23}\definecolor{mapoliveink}{HTML}{3A4A1C}\definecolor{mapolivebg}{HTML}{EDF0E6}&#xa;</xsl:text>
    <xsl:text>\definecolor{mapgold}{HTML}{876801}\definecolor{mapgoldink}{HTML}{6B5200}\definecolor{mapgoldbg}{HTML}{FBF7E8}&#xa;</xsl:text>
    <xsl:text>\definecolor{mapwine}{HTML}{5E011C}\definecolor{mapwineink}{HTML}{5E011C}\definecolor{mapwinebg}{HTML}{F9F3F4}&#xa;</xsl:text>
    <xsl:text>\definecolor{mapgrey}{HTML}{8A8A80}\definecolor{mapgreyink}{HTML}{5D5D55}\definecolor{mapgreybg}{HTML}{FFFFFF}&#xa;</xsl:text>
    <!-- a chapter: a bar in the chapter color; nothing may break right after it -->
    <xsl:text>\newtcolorbox{mapchapter}[1]{enhanced, colback=map#1, colframe=map#1, coltext=white, arc=1.5pt, boxrule=0pt,&#xa;</xsl:text>
    <xsl:text>  left=5pt, right=5pt, top=2.5pt, bottom=2.5pt, before skip=9pt, after={\par\nobreak\vskip 0pt},&#xa;</xsl:text>
    <xsl:text>  fontupper=\small\bfseries\hypersetup{urlcolor=white}}&#xa;</xsl:text>
    <!-- the line that runs down from a chapter along its sessions: #1 is the color, -->
    <!-- the mark on the line is a tick to the box (tick) or nothing (plain)           -->
    <xsl:text>\tikzset{maptrunk/.style={line width=0.9pt, line cap=round}}&#xa;</xsl:text>
    <xsl:text>\newcommand{\maptick}[1]{\draw[maptrunk, #1] ([xshift=-8.5pt, yshift=3.6pt]frame.north west) -- ([xshift=-8.5pt, yshift=-8.5pt]frame.north west) -- ([yshift=-8.5pt]frame.north west);}&#xa;</xsl:text>
    <xsl:text>\newcommand{\maprest}[1]{\draw[maptrunk, #1] ([xshift=-8.5pt, yshift=-8.5pt]frame.north west) -- ([xshift=-8.5pt]frame.south west);}&#xa;</xsl:text>
    <xsl:text>\newcommand{\mappass}[1]{\draw[maptrunk, #1] ([xshift=-8.5pt, yshift=3.6pt]frame.north west) -- ([xshift=-8.5pt]frame.south west);}&#xa;</xsl:text>
    <!-- a session: {color}{frame color}{frame width}{what to draw on the line} -->
    <xsl:text>\newtcolorbox{mapsession}[4]{enhanced, colback=map#1bg, colframe=#2, coltext=black, arc=1.5pt, boxrule=#3,&#xa;</xsl:text>
    <xsl:text>  left=5pt, right=4pt, top=2.5pt, bottom=3pt, left skip=14pt, before skip=3.6pt, after skip=0pt,&#xa;</xsl:text>
    <xsl:text>  fontupper=\footnotesize\raggedright\setlength{\parindent}{0pt}\setlength{\parskip}{1.2pt}\everypar{\hangindent=7pt\hangafter=1}\hypersetup{urlcolor=map#1ink},&#xa;</xsl:text>
    <xsl:text>  overlay={#4}}&#xa;</xsl:text>
    <!-- an exam: a black bar -->
    <xsl:text>\newtcolorbox{mapexam}[1]{enhanced, colback=black, colframe=black, coltext=white, arc=6.5pt, boxrule=0pt,&#xa;</xsl:text>
    <xsl:text>  left=7pt, right=7pt, top=1.8pt, bottom=1.8pt, left skip=14pt, before skip=3.6pt, after skip=0pt,&#xa;</xsl:text>
    <xsl:text>  fontupper=\footnotesize\bfseries\raggedright, overlay={#1}}&#xa;</xsl:text>
    <!-- a day without new topics, and the box of the applications: a dashed frame -->
    <xsl:text>\newtcolorbox{mapoff}[1]{enhanced, colback=white, frame hidden, coltext=mapgreyink, arc=6.5pt, boxrule=0pt,&#xa;</xsl:text>
    <xsl:text>  borderline={0.5pt}{0pt}{mapgrey, dashed}, left=7pt, right=7pt, top=1.8pt, bottom=1.8pt, left skip=14pt,&#xa;</xsl:text>
    <xsl:text>  before skip=3.6pt, after skip=0pt, fontupper=\footnotesize\raggedright, overlay={#1}}&#xa;</xsl:text>
    <xsl:text>\newtcolorbox{mapapps}{enhanced, colback=white, frame hidden, coltext=black, arc=1.5pt, boxrule=0pt,&#xa;</xsl:text>
    <xsl:text>  borderline={0.6pt}{0pt}{mapgrey, dashed}, left=5pt, right=4pt, top=3pt, bottom=3pt, left skip=14pt,&#xa;</xsl:text>
    <xsl:text>  before skip=3.6pt, after skip=0pt,&#xa;</xsl:text>
    <xsl:text>  fontupper=\footnotesize\raggedright\setlength{\parindent}{0pt}\setlength{\parskip}{3.2pt}\everypar{\hangindent=7pt\hangafter=1}\hypersetup{urlcolor=mapgreyink}}&#xa;</xsl:text>
    <xsl:text>\newtcolorbox{mapappschapter}{enhanced, colback=white, frame hidden, coltext=mapgreyink, arc=1.5pt, boxrule=0pt,&#xa;</xsl:text>
    <xsl:text>  borderline={0.6pt}{0pt}{mapgrey, dashed}, left=5pt, right=5pt, top=2.5pt, bottom=2.5pt, before skip=9pt,&#xa;</xsl:text>
    <xsl:text>  after={\par\nobreak\vskip 0pt}, fontupper=\small\bfseries}&#xa;</xsl:text>
    <!-- small labels: in a session heading (filled) and before an application (outlined) -->
    <xsl:text>\newtcbox{\maptag}{enhanced, on line, colback=mapwine, colframe=mapwine, coltext=white, arc=4.5pt, boxrule=0pt,&#xa;</xsl:text>
    <xsl:text>  left=4pt, right=4pt, top=1.2pt, bottom=1.5pt, boxsep=0pt, fontupper=\scriptsize\bfseries}&#xa;</xsl:text>
    <xsl:text>\newtcbox{\mapwhen}{enhanced, on line, colback=white, colframe=mapwine, coltext=mapwine, arc=4.5pt, boxrule=0.4pt,&#xa;</xsl:text>
    <xsl:text>  left=3.5pt, right=3.5pt, top=1.3pt, bottom=1.6pt, boxsep=0pt, fontupper=\scriptsize\bfseries}&#xa;</xsl:text>
    <xsl:text>\setlength{\columnsep}{16pt}&#xa;</xsl:text>
    <xsl:text>\begin{multicols}{2}\raggedcolumns&#xa;</xsl:text>
    <xsl:apply-templates select="li" mode="map-chapter"/>
    <xsl:text>\end{multicols}&#xa;</xsl:text>
    <xsl:text>\endgroup&#xa;</xsl:text>
</xsl:template>

<!-- the color of a chapter, by its number, in the order olive, mustard, wine -->
<xsl:template match="li" mode="map-color">
    <xsl:variable name="n" select="count(preceding-sibling::li) mod 3"/>
    <xsl:choose>
        <xsl:when test="@xml:id = 'map-applications'">grey</xsl:when>
        <xsl:when test="$n = 0">olive</xsl:when>
        <xsl:when test="$n = 1">gold</xsl:when>
        <xsl:otherwise>wine</xsl:otherwise>
    </xsl:choose>
</xsl:template>

<!-- the applications: one dashed box, one line for each -->
<xsl:template match="li[@xml:id='map-applications']" mode="map-chapter">
    <xsl:text>\begin{mapappschapter}</xsl:text>
    <xsl:apply-templates select="p[1]/node()" mode="map"/>
    <xsl:text>\end{mapappschapter}&#xa;</xsl:text>
    <xsl:text>\begin{mapapps}&#xa;</xsl:text>
    <xsl:for-each select="ul/li">
        <xsl:apply-templates select="p[1]/node()" mode="map"/>
        <xsl:text>\par&#xa;</xsl:text>
    </xsl:for-each>
    <xsl:text>\end{mapapps}&#xa;</xsl:text>
</xsl:template>

<!-- a chapter: its bar, then its sessions and the dates between them -->
<xsl:template match="li" mode="map-chapter">
    <xsl:variable name="color">
        <xsl:apply-templates select="." mode="map-color"/>
    </xsl:variable>
    <xsl:text>\begin{mapchapter}{</xsl:text>
    <xsl:value-of select="$color"/>
    <xsl:text>}</xsl:text>
    <xsl:apply-templates select="p[1]/node()" mode="map"/>
    <xsl:text>\end{mapchapter}&#xa;</xsl:text>
    <xsl:for-each select="ul/li">
        <xsl:variable name="last" select="not(following-sibling::li)"/>
        <xsl:choose>
            <xsl:when test="starts-with(@xml:id, 'map-exam')">
                <xsl:text>\begin{mapexam}{</xsl:text>
                <xsl:if test="not($last)">
                    <xsl:text>\mappass{map</xsl:text><xsl:value-of select="$color"/><xsl:text>}</xsl:text>
                </xsl:if>
                <xsl:text>}</xsl:text>
                <xsl:apply-templates select="p[1]/node()" mode="map"/>
                <xsl:text>\end{mapexam}&#xa;</xsl:text>
            </xsl:when>
            <xsl:when test="starts-with(@xml:id, 'map-off')">
                <xsl:text>\begin{mapoff}{</xsl:text>
                <xsl:if test="not($last)">
                    <xsl:text>\mappass{map</xsl:text><xsl:value-of select="$color"/><xsl:text>}</xsl:text>
                </xsl:if>
                <xsl:text>}</xsl:text>
                <xsl:apply-templates select="p[1]/node()" mode="map"/>
                <xsl:text>\end{mapoff}&#xa;</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <!-- a session; one with a label in its heading gets a wine frame -->
                <xsl:text>\begin{mapsession}{</xsl:text>
                <xsl:value-of select="$color"/>
                <xsl:choose>
                    <xsl:when test="p[1]/alert">
                        <xsl:text>}{mapwine}{1.1pt}{</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:text>}{map</xsl:text><xsl:value-of select="$color"/><xsl:text>}{0.5pt}{</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
                <xsl:text>\maptick{map</xsl:text><xsl:value-of select="$color"/><xsl:text>}</xsl:text>
                <xsl:if test="not($last)">
                    <xsl:text>\maprest{map</xsl:text><xsl:value-of select="$color"/><xsl:text>}</xsl:text>
                </xsl:if>
                <xsl:text>}&#xa;</xsl:text>
                <xsl:text>{\color{map</xsl:text><xsl:value-of select="$color"/><xsl:text>ink}</xsl:text>
                <xsl:apply-templates select="p[1]/node()" mode="map"/>
                <xsl:text>\par}&#xa;</xsl:text>
                <xsl:for-each select="p[position() &gt; 1]">
                    <xsl:apply-templates select="node()" mode="map"/>
                    <xsl:text>\par&#xa;</xsl:text>
                </xsl:for-each>
                <xsl:text>\end{mapsession}&#xa;</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:for-each>
</xsl:template>

<!-- Inside the map: text, mathematics and dashes as PreTeXt writes them; -->
<!-- a link without a footnote; emphasis according to where it stands.    -->
<xsl:template match="node()" mode="map">
    <xsl:apply-templates select="."/>
</xsl:template>

<xsl:template match="url" mode="map">
    <xsl:text>\href{</xsl:text>
    <xsl:call-template name="escape-url-to-latex">
        <xsl:with-param name="text" select="@href"/>
    </xsl:call-template>
    <xsl:text>}{\textbf{</xsl:text>
    <xsl:apply-templates/>
    <xsl:text>}}</xsl:text>
</xsl:template>

<!-- in a chapter bar: the sessions it takes, in small italics -->
<xsl:template match="ul[@xml:id='session-map']/li/p/em" mode="map">
    <xsl:text>\unskip\nobreak\hfil\penalty50\hskip 0.8em\hbox{}\nobreak\hfil{\normalfont\footnotesize\itshape\mbox{</xsl:text>
    <xsl:apply-templates/>
    <xsl:text>}}\parfillskip=0pt\finalhyphendemerits=0\par</xsl:text>
</xsl:template>

<!-- in a session heading: "Session N" in bold -->
<xsl:template match="ul[@xml:id='session-map']/li/ul/li/p/em" mode="map">
    <xsl:text>\textbf{</xsl:text>
    <xsl:apply-templates/>
    <xsl:text>}</xsl:text>
</xsl:template>

<!-- before an application: the exam it could come before -->
<xsl:template match="li[@xml:id='map-applications']/ul/li/p/em" mode="map" priority="2">
    <xsl:text>\mapwhen{</xsl:text>
    <xsl:apply-templates/>
    <xsl:text>}</xsl:text>
</xsl:template>

<!-- a label in a session heading; the name of an exam is already bold -->
<xsl:template match="alert" mode="map">
    <xsl:choose>
        <xsl:when test="starts-with(ancestor::li[1]/@xml:id, 'map-s-')">
            <xsl:text>\hfill\maptag{</xsl:text>
            <xsl:apply-templates/>
            <xsl:text>}</xsl:text>
        </xsl:when>
        <xsl:otherwise>
            <xsl:apply-templates/>
        </xsl:otherwise>
    </xsl:choose>
</xsl:template>

</xsl:stylesheet>

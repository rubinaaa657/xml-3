<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:key name="kByTeacher" match="course" use="teacher"/>
  <xsl:key name="kByTopic" match="course" use="topics/topic"/>

  <xsl:template match="/">
    <html>
      <body>
        <h1>Наши курсы</h1>

        <h3>Курсы, которые читает Борисов И.О.</h3>
        <ul>
          <xsl:for-each select="key('kByTeacher', 'Борисов И.О.')">
            <li><xsl:value-of select="title"/></li>
          </xsl:for-each>
        </ul>

        <h3>Курсы, которые используют XML</h3>
        <ul>
          <xsl:for-each select="key('kByTopic', 'XML')">
            <li><xsl:value-of select="title"/></li>
          </xsl:for-each>
        </ul>

        <h3>Курсы Борисова с темой XSLT</h3>
        <ul>
          <xsl:for-each select="key('kByTeacher', 'Борисов И.О.')[topics/topic = 'XSLT']">
            <li><xsl:value-of select="title"/></li>
          </xsl:for-each>
        </ul>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>

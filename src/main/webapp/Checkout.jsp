<%--
    Document   : Checkout
    Modifié    : TP1 - Remplacement des scriptlets par EL et JSTL
--%>

<%@ page session="true" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<html>
<head>
  <title>Checkout Musique sans frontières</title>
</head>
<body bgcolor="#33CCFF">
  <font face="Times New Roman,Times" size="+3">
    Checkout Musique sans frontières
  </font>
  <hr><p>
  <center>
  <table border="0" cellpadding="0" width="100%" bgcolor="#FFFFFF">
    <tr>
      <td><b>ALBUM</b></td>
      <td><b>ARTIST</b></td>
      <td><b>COUNTRY</b></td>
      <td><b>PRICE</b></td>
      <td><b>QUANTITY</b></td>
    </tr>

    <c:forEach var="anOrder" items="${sessionScope.shoppingcart}">
    <tr>
      <td><b>${anOrder.album}</b></td>
      <td><b>${anOrder.artist}</b></td>
      <td><b>${anOrder.country}</b></td>
      <td><b>${anOrder.price}</b></td>
      <td><b>${anOrder.quantity}</b></td>
    </tr>
    </c:forEach>

    <tr>
      <td>&nbsp;</td>
      <td>&nbsp;</td>
      <td><b>TOTAL</b></td>
      <td><b>$${requestScope.amount}</b></td>
      <td>&nbsp;</td>
    </tr>
  </table>
  <p>
  <a href="EShop.jsp">Continuer à magasiner!</a>
  </center>

  <%-- session.invalidate() n'a pas d'équivalent en JSTL pur --%>
  <% session.invalidate(); %>

</body>
</html>

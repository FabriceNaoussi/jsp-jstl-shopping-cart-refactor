<%--
    Document   : panier
    Modifié    : TP1 - Remplacement des scriptlets par EL et JSTL
--%>

<%@ page session="true" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<c:if test="${not empty sessionScope.shoppingcart}">
<center>
<table border="0" cellpadding="0" width="100%" bgcolor="#FFFFFF">
  <tr>
    <td><b>ALBUM</b></td>
    <td><b>ARTIST</b></td>
    <td><b>COUNTRY</b></td>
    <td><b>PRICE</b></td>
    <td><b>QUANTITY</b></td>
    <td></td>
  </tr>

  <c:forEach var="anOrder" items="${sessionScope.shoppingcart}" varStatus="status">
  <tr>
    <td><b>${anOrder.album}</b></td>
    <td><b>${anOrder.artist}</b></td>
    <td><b>${anOrder.country}</b></td>
    <td><b>${anOrder.price}</b></td>
    <td><b>${anOrder.quantity}</b></td>
    <td>
      <form name="deleteForm" action="ShoppingServlet_0" method="POST">
        <input type="submit" value="Delete">
        <input type="hidden" name="delindex" value="${status.index}">
        <input type="hidden" name="action" value="DELETE">
      </form>
    </td>
  </tr>
  </c:forEach>

</table>
<p>
<form name="checkoutForm" action="ShoppingServlet_0" method="POST">
  <input type="hidden" name="action" value="CHECKOUT">
  <input type="submit" name="Checkout" value="Checkout">
</form>
</center>
  <a href="Test">pdf</a>
</c:if>

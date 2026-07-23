<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<%@include file="../header.jsp"%>

<div class="container mt-4">
  <h1>Liste des Produits</h1>
  <a class="btn btn-success mb-3" href="${pageContext.request.contextPath}/product/new">Add</a>

  <table class="table table-striped">
    <thead>
    <tr>
      <th>Id</th>
      <th>Libelle</th>
      <th>Prix</th>
      <th>Type</th>
      <th></th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="product" items="${products}">
      <tr>
        <td>${product.id}</td>
        <td>${product.libelle}</td>
        <td>${product.prix}</td>
        <td>${product.type.libelle}</td>
        <td>
          <a class="btn btn-danger btn-sm" href="${pageContext.request.contextPath}/product/delete/${product.id}">Delete</a>
          <a class="btn btn-primary btn-sm" href="${pageContext.request.contextPath}/product/edit/${product.id}">Update</a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div>

</body>
</html>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<%@include file="../header.jsp"%>

<div class="container mt-4">
  <h1>Liste des Types</h1>
  <a class="btn btn-success mb-3" href="${pageContext.request.contextPath}/type/new">Add</a>

  <table class="table table-striped">
    <thead>
    <tr>
      <th>Id</th>
      <th>Libelle</th>
      <th></th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="type" items="${types}">
      <tr>
        <td>${type.id}</td>
        <td>${type.libelle}</td>
        <td>
          <a class="btn btn-danger btn-sm" href="${pageContext.request.contextPath}/type/delete/${type.id}">Delete</a>
          <a class="btn btn-primary btn-sm" href="${pageContext.request.contextPath}/type/edit/${type.id}">Update</a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div>

</body>
</html>
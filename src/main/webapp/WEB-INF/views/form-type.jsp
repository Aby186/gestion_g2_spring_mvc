<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<%@include file="../header.jsp"%>

<div class="container mt-4">
  <h1>Formulaire Type</h1>

  <form action="${pageContext.request.contextPath}/type" method="post">
    <input type="text" hidden="" name="id" value="${type.id}">
    <div class="mb-3">
      <label for="Libelle">Libelle</label>
      <input type="text" class="form-control" name="libelle" value ="${type.libelle}" />
    </div>
    <button type="submit" class="btn btn-success">Enregistrer</button>
  </form>
</div>

</body>
</html>
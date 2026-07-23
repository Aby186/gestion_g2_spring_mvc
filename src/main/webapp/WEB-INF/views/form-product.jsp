<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<%@include file="../header.jsp"%>

<div class="container mt-4">
    <h1>Formulaire Produit</h1>

    <form action="${pageContext.request.contextPath}/product" method="post">
        <input type="text" hidden="" name="id" value="${product.id}">
        <div class="mb-3">
            <label for="Libelle">Libelle</label>
            <input type="text" class="form-control" name="libelle" value ="${product.libelle}" />
        </div>
        <div class="mb-3">
            <label for="">Prix</label>
            <input type="number" class="form-control" name="prix" value ="${product.prix}" />
        </div>
        <div class="mb-3">
            <label for="">Type</label>
            <select class="form-control" name="type.id">
                <c:forEach var="type" items="${types}">
                    <option value="${type.id}" ${type.id == product.type.id ? 'selected' : ''}>${type.libelle}</option>
                </c:forEach>
            </select>
        </div>
        <button type="submit" class="btn btn-success">Enregistrer</button>
    </form>
</div>

</body>
</html>
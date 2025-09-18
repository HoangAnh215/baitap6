<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${video.id == null ? 'Add Video' : 'Edit Video'}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">

<div class="card shadow-lg">
    <div class="card-header ${video.id == null ? 'bg-success text-white' : 'bg-warning text-dark'}">
        <h2 class="mb-0">
            ${video.id == null ? 'Add New Video' : 'Edit Video'}
        </h2>
    </div>
    <div class="card-body">

        <form:form method="post" modelAttribute="video"
                   action="${pageContext.request.contextPath}/admin/videos/saveOrUpdate">

            <form:hidden path="id"/>

            <!-- Title -->
            <div class="mb-3">
                <label class="form-label">Title</label>
                <form:input path="title" cssClass="form-control"/>
                <form:errors path="title" cssClass="text-danger"/>
            </div>

            <!-- Description -->
            <div class="mb-3">
                <label class="form-label">Description</label>
                <form:textarea path="description" cssClass="form-control" rows="4"/>
                <form:errors path="description" cssClass="text-danger"/>
            </div>

            <!-- URL -->
            <div class="mb-3">
                <label class="form-label">URL</label>
                <form:input path="url" cssClass="form-control" placeholder="https://youtube.com/..."/>
                <form:errors path="url" cssClass="text-danger"/>
            </div>

            <!-- Category (tùy chọn) -->
            <c:if test="${not empty categories}">
                <div class="mb-3">
                    <label class="form-label">Category</label>
                    <form:select path="category.id" cssClass="form-select">
                        <form:options items="${categories}" itemValue="id" itemLabel="categoryName"/>
                    </form:select>
                    <form:errors path="category" cssClass="text-danger"/>
                </div>
            </c:if>

            <!-- Actions -->
            <button type="submit" class="btn btn-primary">
                    ${video.id == null ? 'Save' : 'Update'}
            </button>
            <a href="${pageContext.request.contextPath}/admin/videos" class="btn btn-secondary">Back to list</a>
        </form:form>
    </div>
</div>

</body>
</html>

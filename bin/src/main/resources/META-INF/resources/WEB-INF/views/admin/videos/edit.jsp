<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Video</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-7 col-lg-6">
            <div class="card shadow-lg border-0 rounded-4">
                <div class="card-header bg-primary text-white text-center rounded-top-4">
                    <h4 class="mb-0">
                        <i class="bi bi-pencil-square me-2"></i>
                        Edit Video
                    </h4>
                </div>
                <div class="card-body p-4">

                    <form:form method="post" modelAttribute="video"
                               action="${pageContext.request.contextPath}/admin/videos/saveOrUpdate">

                        <form:hidden path="id"/>

                        <!-- Title -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">
                                <i class="bi bi-type me-1"></i> Title
                            </label>
                            <form:input path="title" cssClass="form-control" placeholder="Enter video title"/>
                            <form:errors path="title" cssClass="text-danger small"/>
                        </div>

                        <!-- Description -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">
                                <i class="bi bi-card-text me-1"></i> Description
                            </label>
                            <form:textarea path="description" cssClass="form-control" rows="4"
                                           placeholder="Enter video description"/>
                            <form:errors path="description" cssClass="text-danger small"/>
                        </div>

                        <!-- URL -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">
                                <i class="bi bi-link-45deg me-1"></i> Video URL
                            </label>
                            <form:input path="url" cssClass="form-control" placeholder="https://youtube.com/..."/>
                            <form:errors path="url" cssClass="text-danger small"/>
                        </div>

                        <%-- Nếu muốn thêm Category thì bật lại khối này
                        <div class="mb-3">
                            <label class="form-label fw-semibold">
                                <i class="bi bi-folder2-open me-1"></i> Category
                            </label>
                            <form:select path="category.id" cssClass="form-select">
                                <form:options items="${categories}" itemValue="id" itemLabel="categoryName"/>
                            </form:select>
                        </div>
                        --%>

                        <!-- Actions -->
                        <div class="d-flex justify-content-between mt-4">
                            <a href="${pageContext.request.contextPath}/admin/videos"
                               class="btn btn-outline-secondary">
                                <i class="bi bi-arrow-left"></i> Back
                            </a>
                            <button type="submit" class="btn btn-success">
                                <i class="bi bi-save"></i> Update
                            </button>
                        </div>

                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

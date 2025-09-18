<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${video.id == null ? 'Add Video' : 'Edit Video'}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-8 col-md-10">
            <div class="card shadow border-0 rounded-4">
                <div class="card-header text-white rounded-top-4
                     ${video.id == null ? 'bg-success' : 'bg-warning text-dark'}">
                    <h4 class="mb-0">
                        <i class="bi ${video.id == null ? 'bi-plus-circle' : 'bi-pencil-square'} me-2"></i>
                        ${video.id == null ? 'Add New Video' : 'Edit Video'}
                    </h4>
                </div>
                <div class="card-body p-4">
                    <form:form method="post" modelAttribute="video"
                               action="${pageContext.request.contextPath}/admin/videos/saveOrUpdate">
                        <form:hidden path="id"/>

                        <div class="row g-3">
                            <!-- Title -->
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">
                                    <i class="bi bi-fonts me-1"></i> Title
                                </label>
                                <form:input path="title" cssClass="form-control" placeholder="Enter video title"/>
                                <form:errors path="title" cssClass="text-danger small"/>
                            </div>

                            <!-- URL -->
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">
                                    <i class="bi bi-link-45deg me-1"></i> URL
                                </label>
                                <form:input path="url" cssClass="form-control" placeholder="https://youtube.com/..."/>
                                <form:errors path="url" cssClass="text-danger small"/>
                            </div>

                            <!-- Description -->
                            <div class="col-12">
                                <label class="form-label fw-semibold">
                                    <i class="bi bi-card-text me-1"></i> Description
                                </label>
                                <form:textarea path="description" cssClass="form-control" rows="4"
                                               placeholder="Enter description"/>
                                <form:errors path="description" cssClass="text-danger small"/>
                            </div>

                            <!-- Category -->
                            <c:if test="${not empty categories}">
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold">
                                        <i class="bi bi-folder2-open me-1"></i> Category
                                    </label>
                                    <form:select path="category.id" cssClass="form-select">
                                        <form:options items="${categories}" itemValue="id" itemLabel="categoryName"/>
                                    </form:select>
                                    <form:errors path="category" cssClass="text-danger small"/>
                                </div>
                            </c:if>
                        </div>

                        <!-- Actions -->
                        <div class="d-flex justify-content-end gap-2 mt-4">
                            <a href="${pageContext.request.contextPath}/admin/videos" class="btn btn-outline-secondary">
                                <i class="bi bi-arrow-left"></i> Back
                            </a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-save"></i> ${video.id == null ? 'Save' : 'Update'}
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

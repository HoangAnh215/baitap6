<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Category</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-white">

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-8 col-xl-6">
            <div class="border rounded-4 shadow-sm bg-light p-4">
                
                <!-- Tiêu đề -->
                <div class="text-center mb-4">
                    <h3 class="fw-bold text-warning">
                        <i class="bi bi-pencil-fill me-2"></i>
                        Edit Category
                    </h3>
                    <p class="text-muted mb-0">Update the details of an existing category</p>
                </div>

                <!-- Form -->
                <form:form method="post" modelAttribute="category"
                           action="${pageContext.request.contextPath}/admin/categories/saveOrUpdate">
                    <form:hidden path="id"/>

                    <!-- Category Name -->
                    <div class="row mb-3">
                        <label class="col-sm-4 col-form-label fw-semibold">
                            <i class="bi bi-tag me-1"></i> Category Name
                        </label>
                        <div class="col-sm-8">
                            <form:input path="categoryName" cssClass="form-control" placeholder="Enter category name"/>
                            <form:errors path="categoryName" cssClass="text-danger small"/>
                        </div>
                    </div>

                    <!-- Action Buttons -->
                    <div class="text-center mt-4">
                        <a href="${pageContext.request.contextPath}/admin/categories"
                           class="btn btn-outline-secondary me-2 px-4">
                            <i class="bi bi-arrow-left"></i> Back
                        </a>
                        <button type="submit" class="btn btn-success px-4">
                            <i class="bi bi-check-circle"></i> Update
                        </button>
                    </div>
                </form:form>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

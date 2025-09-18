<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Categories</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-white">

<div class="container py-5">

    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="fw-bold text-primary mb-0">
            <i class="bi bi-folder2-open me-2"></i> Categories
        </h3>
        <a href="${pageContext.request.contextPath}/admin/categories/add" class="btn btn-success">
            <i class="bi bi-plus-circle"></i> Add Category
        </a>
    </div>

    <!-- Search form -->
    <form class="input-group mb-4" action="${pageContext.request.contextPath}/admin/categories/search" method="get">
        <input type="text" name="name" class="form-control" placeholder="🔍 Search by category name..."/>
        <button class="btn btn-outline-primary" type="submit">
            <i class="bi bi-search"></i>
        </button>
    </form>

    <!-- Category Cards -->
    <div class="row g-4">
        <c:forEach var="cat" items="${categories}">
            <div class="col-md-6 col-lg-4">
                <div class="card shadow-sm border-0 h-100 rounded-4">
                    <div class="card-body d-flex flex-column">
                        <h5 class="card-title text-primary fw-semibold">
                            <i class="bi bi-folder-fill text-warning me-1"></i> ${cat.categoryName}
                        </h5>
                        <p class="text-muted small mb-4">ID: ${cat.id}</p>

                        <!-- Actions -->
                        <div class="mt-auto d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/admin/categories/edit/${cat.id}"
                               class="btn btn-sm btn-outline-warning">
                                <i class="bi bi-pencil-square"></i> Edit
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/categories/delete/${cat.id}"
                               class="btn btn-sm btn-outline-danger"
                               onclick="return confirm('Are you sure you want to delete this category?');">
                                <i class="bi bi-trash"></i> Delete
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>

        <!-- Nếu không có category -->
        <c:if test="${empty categories}">
            <div class="col-12 text-center text-muted py-5">
                <i class="bi bi-emoji-frown fs-1"></i>
                <p class="mt-2">No categories found</p>
            </div>
        </c:if>
    </div>

</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

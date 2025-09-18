<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container py-5">
    <div class="text-center mb-5">
        <h1 class="fw-bold text-primary">
            <i class="bi bi-speedometer2"></i> Admin Dashboard
        </h1>
        <p class="text-muted">Quick access to manage system modules</p>
    </div>

    <div class="row g-4">
        <!-- Categories -->
        <div class="col-md-4">
            <div class="card shadow-sm h-100 border-0">
                <div class="card-body text-center">
                    <i class="bi bi-folder-fill text-warning fs-1"></i>
                    <h5 class="card-title mt-3">Manage Categories</h5>
                    <p class="card-text text-muted">Add, edit or delete categories for videos.</p>
                    <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-primary">
                        Go to Categories
                    </a>
                </div>
            </div>
        </div>

        <!-- Users -->
        <div class="col-md-4">
            <div class="card shadow-sm h-100 border-0">
                <div class="card-body text-center">
                    <i class="bi bi-people-fill text-success fs-1"></i>
                    <h5 class="card-title mt-3">Manage Users</h5>
                    <p class="card-text text-muted">View and control user accounts and roles.</p>
                    <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-outline-primary">
                        Go to Users
                    </a>
                </div>
            </div>
        </div>

        <!-- Videos -->
        <div class="col-md-4">
            <div class="card shadow-sm h-100 border-0">
                <div class="card-body text-center">
                    <i class="bi bi-play-btn-fill text-danger fs-1"></i>
                    <h5 class="card-title mt-3">Manage Videos</h5>
                    <p class="card-text text-muted">Upload, edit and organize video content.</p>
                    <a href="${pageContext.request.contextPath}/admin/videos" class="btn btn-outline-primary">
                        Go to Videos
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

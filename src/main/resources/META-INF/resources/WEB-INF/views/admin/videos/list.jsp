<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Video List</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container py-5">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold text-primary">
            <i class="bi bi-collection-play"></i> Video Library
        </h2>
        <a href="${pageContext.request.contextPath}/admin/videos/add" class="btn btn-success">
            <i class="bi bi-plus-circle"></i> Add Video
        </a>
    </div>

    <!-- Search form -->
    <form class="row g-3 mb-4" action="${pageContext.request.contextPath}/admin/videos/search" method="get">
        <div class="col-md-8">
            <input type="text" name="name" class="form-control"
                   placeholder="🔍 Search by title..." value="${param.name}"/>
        </div>
        <div class="col-md-2">
            <button type="submit" class="btn btn-primary w-100">
                <i class="bi bi-search"></i> Search
            </button>
        </div>
    </form>

    <!-- Video grid -->
    <div class="row g-4">
        <c:forEach var="video" items="${videos}">
            <div class="col-md-6 col-lg-4">
                <div class="card h-100 shadow-sm">
                    <div class="card-body d-flex flex-column">
                        <h5 class="card-title text-truncate">
                            <i class="bi bi-film text-danger"></i> ${video.title}
                        </h5>
                        <p class="card-text text-muted small flex-grow-1">
                                ${video.description}
                        </p>
                        <div class="d-flex justify-content-between align-items-center mt-3">
                            <a href="${video.url}" target="_blank" class="btn btn-outline-info btn-sm">
                                <i class="bi bi-play-circle"></i> Watch
                            </a>
                            <div>
                                <a href="${pageContext.request.contextPath}/admin/videos/edit/${video.id}"
                                   class="btn btn-warning btn-sm">
                                    <i class="bi bi-pencil-square"></i>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/videos/delete/${video.id}"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Are you sure?')">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>

        <!-- Khi không có video -->
        <c:if test="${empty videos}">
            <div class="col-12 text-center text-muted py-5">
                <i class="bi bi-emoji-frown fs-1"></i>
                <p class="mt-2">No videos found</p>
            </div>
        </c:if>
    </div>
</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

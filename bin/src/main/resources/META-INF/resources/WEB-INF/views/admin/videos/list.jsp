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
        <h2 class="fw-bold text-dark">
            <i class="bi bi-camera-reels me-2 text-primary"></i> Manage Videos
        </h2>
        <a href="${pageContext.request.contextPath}/admin/videos/add" class="btn btn-success">
            <i class="bi bi-plus-circle me-1"></i> Add Video
        </a>
    </div>

    <!-- Search -->
    <form class="row g-2 mb-4" action="${pageContext.request.contextPath}/admin/videos/search" method="get">
        <div class="col-md-9">
            <input type="text" name="name" class="form-control"
                   placeholder="Search by title..." value="${param.name}"/>
        </div>
        <div class="col-md-3 d-grid">
            <button type="submit" class="btn btn-primary">
                <i class="bi bi-search"></i> Search
            </button>
        </div>
    </form>

    <!-- Table view -->
    <div class="card shadow-sm">
        <div class="card-body p-0">
            <c:if test="${not empty videos}">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th style="width: 5%">#</th>
                            <th style="width: 25%">Title</th>
                            <th>Description</th>
                            <th style="width: 20%">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="video" items="${videos}" varStatus="st">
                            <tr>
                                <td>${st.index + 1}</td>
                                <td class="fw-semibold text-truncate" style="max-width: 180px;">
                                    <i class="bi bi-film text-danger me-1"></i> ${video.title}
                                </td>
                                <td class="text-muted small text-truncate" style="max-width: 300px;">
                                    ${video.description}
                                </td>
                                <td>
                                    <a href="${video.url}" target="_blank" class="btn btn-outline-info btn-sm me-1">
                                        <i class="bi bi-play-circle"></i> Watch
                                    </a>
                                    <a href="${pageContext.request.contextPath}/admin/videos/edit/${video.id}" 
                                       class="btn btn-warning btn-sm me-1">
                                        <i class="bi bi-pencil"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/admin/videos/delete/${video.id}" 
                                       class="btn btn-danger btn-sm"
                                       onclick="return confirm('Are you sure?')">
                                        <i class="bi bi-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>

            <!-- Empty state -->
            <c:if test="${empty videos}">
                <div class="text-center text-muted py-5">
                    <i class="bi bi-emoji-frown fs-1"></i>
                    <p class="mt-2">No videos found</p>
                </div>
            </c:if>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

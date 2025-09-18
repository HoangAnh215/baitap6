<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User List</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow border-0 rounded-4">
        <div class="card-header bg-gradient text-white rounded-top-4"
             style="background: linear-gradient(90deg,#007bff,#00c6ff);">
            <h3 class="mb-0"><i class="bi bi-people-fill me-2"></i>User Management</h3>
        </div>
        <div class="card-body">

            <!-- Search + Add -->
            <div class="row align-items-center mb-4">
                <div class="col-md-8">
                    <form class="d-flex" action="${pageContext.request.contextPath}/admin/users/search" method="get">
                        <input type="text" name="name" class="form-control me-2"
                               placeholder="Search by username or email" value="${param.name}"/>
                        <button type="submit" class="btn btn-outline-primary">
                            <i class="bi bi-search"></i> Search
                        </button>
                    </form>
                </div>
                <div class="col-md-4 text-end mt-2 mt-md-0">
                    <a href="${pageContext.request.contextPath}/admin/users/add" class="btn btn-success">
                        <i class="bi bi-person-plus"></i> Add User
                    </a>
                </div>
            </div>

            <!-- Table -->
            <div class="table-responsive">
                <table class="table table-hover table-bordered align-middle rounded-3 overflow-hidden">
                    <thead class="table-primary">
                    <tr>
                        <th style="width:5%">#</th>
                        <th style="width:20%">Username</th>
                        <th style="width:25%">Email</th>
                        <th style="width:15%">Role</th>
                        <th style="width:20%" class="text-center">Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:if test="${empty users}">
                        <tr>
                            <td colspan="5" class="text-center text-muted">No users found</td>
                        </tr>
                    </c:if>

                    <c:forEach var="user" items="${users}" varStatus="loop">
                        <tr>
                            <td>${loop.index + 1}</td>
                            <td>${user.username}</td>
                            <td>${user.email}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${user.role == 'ADMIN'}">
                                        <span class="badge bg-danger">Admin</span>
                                    </c:when>
                                    <c:when test="${user.role == 'MANAGER'}">
                                        <span class="badge bg-info">Manager</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-success">User</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/admin/users/edit/${user.id}"
                                   class="btn btn-sm btn-warning me-1">
                                    <i class="bi bi-pencil-square"></i> Edit
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/users/delete/${user.id}"
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirm('Are you sure you want to delete this user?');">
                                    <i class="bi bi-trash"></i> Delete
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <!-- Pagination -->
            <c:if test="${totalPages > 1}">
                <nav>
                    <ul class="pagination justify-content-center pagination-rounded">
                        <c:forEach var="page" begin="1" end="${totalPages}">
                            <li class="page-item ${page == currentPage ? 'active' : ''}">
                                <a class="page-link" href="?page=${page}&name=${param.name}">${page}</a>
                            </li>
                        </c:forEach>
                    </ul>
                </nav>
            </c:if>

        </div>
    </div>
</div>

<!-- Bootstrap Icons + JS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

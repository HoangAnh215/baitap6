<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add User</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-white">

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-7">
            <div class="card border-0 shadow rounded-4">
                <div class="card-header bg-dark text-white text-center rounded-top-4 py-3">
                    <h3 class="mb-0">
                        <i class="bi bi-person-plus fs-4 me-2"></i>
                        Create New User
                    </h3>
                </div>
                <div class="card-body p-5">
                    <form:form method="post" modelAttribute="user"
                               action="${pageContext.request.contextPath}/admin/users/saveOrUpdate">

                        <!-- Username -->
                        <div class="row mb-4">
                            <label class="col-sm-3 col-form-label fw-semibold">
                                <i class="bi bi-person me-1 text-primary"></i> Username
                            </label>
                            <div class="col-sm-9">
                                <form:input path="username" cssClass="form-control" placeholder="Enter username"/>
                                <form:errors path="username" cssClass="text-danger small"/>
                            </div>
                        </div>

                        <!-- Email -->
                        <div class="row mb-4">
                            <label class="col-sm-3 col-form-label fw-semibold">
                                <i class="bi bi-envelope me-1 text-success"></i> Email
                            </label>
                            <div class="col-sm-9">
                                <form:input path="email" cssClass="form-control" placeholder="Enter email"/>
                                <form:errors path="email" cssClass="text-danger small"/>
                            </div>
                        </div>

                        <!-- Password -->
                        <div class="row mb-4">
                            <label class="col-sm-3 col-form-label fw-semibold">
                                <i class="bi bi-lock me-1 text-danger"></i> Password
                            </label>
                            <div class="col-sm-9">
                                <form:password path="password" cssClass="form-control" placeholder="Enter password"/>
                                <form:errors path="password" cssClass="text-danger small"/>
                            </div>
                        </div>

                        <!-- Role -->
                        <div class="row mb-4">
                            <label class="col-sm-3 col-form-label fw-semibold">
                                <i class="bi bi-shield-lock me-1 text-warning"></i> Role
                            </label>
                            <div class="col-sm-9">
                                <form:select path="role" cssClass="form-select">
                                    <form:option value="" label="-- Select Role --"/>
                                    <form:option value="ADMIN" label="Admin"/>
                                    <form:option value="USER" label="User"/>
                                    <form:option value="MANAGER" label="Manager"/>
                                </form:select>
                                <form:errors path="role" cssClass="text-danger small"/>
                            </div>
                        </div>

                        <!-- Buttons -->
                        <div class="d-flex justify-content-end gap-2 mt-4">
                            <a href="${pageContext.request.contextPath}/admin/users"
                               class="btn btn-outline-secondary px-4">
                                <i class="bi bi-arrow-left"></i> Back
                            </a>
                            <button type="submit" class="btn btn-success px-4">
                                <i class="bi bi-check-circle"></i> Save User
                            </button>
                        </div>

                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

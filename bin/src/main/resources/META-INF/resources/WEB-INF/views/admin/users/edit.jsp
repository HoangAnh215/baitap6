<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit User</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .card-header-custom {
            background: linear-gradient(45deg, #f6d365, #fda085);
        }
    </style>
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card shadow border-0 rounded-4 border-primary">
                <div class="card-header card-header-custom text-white text-center rounded-top-4 py-3">
                    <h4 class="mb-0">
                        <i class="bi bi-pencil-square me-2"></i> Edit User
                    </h4>
                </div>
                <div class="card-body p-4">
                    <form:form method="post" modelAttribute="user"
                               action="${pageContext.request.contextPath}/admin/users/saveOrUpdate">

                        <form:hidden path="id"/>

                        <div class="row g-3">
                            <!-- Username -->
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">
                                    <i class="bi bi-person me-1"></i> Username
                                </label>
                                <form:input path="username" cssClass="form-control" placeholder="Enter username"/>
                                <form:errors path="username" cssClass="text-danger small"/>
                            </div>

                            <!-- Email -->
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">
                                    <i class="bi bi-envelope me-1"></i> Email
                                </label>
                                <form:input path="email" cssClass="form-control" placeholder="Enter email"/>
                                <form:errors path="email" cssClass="text-danger small"/>
                            </div>

                            <!-- Password -->
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">
                                    <i class="bi bi-lock me-1"></i> Password
                                </label>
                                <form:password path="password" cssClass="form-control" placeholder="Enter password"/>
                                <form:errors path="password" cssClass="text-danger small"/>
                            </div>

                            <!-- Role -->
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">
                                    <i class="bi bi-shield-lock me-1"></i> Role
                                </label>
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
                        <div class="text-center mt-4">
                            <a href="${pageContext.request.contextPath}/admin/users"
                               class="btn btn-outline-secondary me-2">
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

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="../includes/header.jsp">
            <jsp:param name="title" value="Manage Users" />
        </jsp:include>

        <div class="container py-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h1><i class="bi bi-people me-2"></i>Manage Users</h1>
                <a href="admin" class="btn btn-outline-custom btn-sm"><i class="bi bi-arrow-left me-1"></i>Dashboard</a>
            </div>

            <div class="table-responsive">
                <table class="table table-dark-custom">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Joined</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="user" items="${users}">
                            <tr>
                                <td>${user.id}</td>
                                <td style="font-weight: 600;">${user.name}</td>
                                <td style="color: var(--text-secondary);">${user.email}</td>
                                <td>
                                    <span class="genre-tag"
                                        style="${user.role == 'admin' ? 'background: rgba(245,197,24,0.15); color: var(--accent); border-color: rgba(245,197,24,0.3);' : ''}">
                                        ${user.role}
                                    </span>
                                </td>
                                <td style="color: var(--text-muted);">${user.createdAt}</td>
                                <td>
                                    <c:if test="${user.role != 'admin'}">
                                        <a href="admin?action=deleteUser&id=${user.id}"
                                            class="btn btn-sm btn-delete-confirm"
                                            style="color: var(--primary); border: 1px solid var(--primary); padding: 0.25rem 0.5rem; border-radius: var(--radius-sm);">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <jsp:include page="../includes/footer.jsp" />
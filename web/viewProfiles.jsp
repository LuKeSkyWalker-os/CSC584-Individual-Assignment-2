
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.net.URLEncoder"%>
<%@page import="com.csc584.ProfileBean"%>

<%!
    // Escape HTML characters for safe display
    public String escapeHtml(Object value) {
        if (value == null) {
            return "";
        }

        return value.toString()
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");
    }
%>

<%
    // Retrieve profiles from Servlet
    List<ProfileBean> profiles =
        (List<ProfileBean>) request.getAttribute("profiles");

    // Prevent direct access without profile records
    if (profiles == null) {
        response.sendRedirect(
            request.getContextPath()
            + "/ProfileServlet?action=list"
        );
        return;
    }

    String keyword = escapeHtml(
        request.getAttribute("keyword")
    );

    String programme = escapeHtml(
        request.getAttribute("programme")
    );

    String hobbies = escapeHtml(
        request.getAttribute("hobbies")
    );

    String status = request.getParameter("status");

    boolean searchMode = Boolean.TRUE.equals(
        request.getAttribute("searchMode")
    );

    boolean filterMode = Boolean.TRUE.equals(
        request.getAttribute("filterMode")
    );

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>All Student Profiles | CSC584</title>

    <!-- External CSS -->
    <link rel="stylesheet"
          href="<%= contextPath %>/style.css">

</head>

<body>

    <div class="container wide-container">

        <!-- PAGE HEADER -->
        <div class="page-header">

            <h1>Student Profile Management System</h1>

            <p>View and manage all student profiles.</p>

        </div>

        <!-- NAVIGATION -->
        <div class="navigation">

            <a href="<%= contextPath %>/index.jsp"
               class="nav-btn">
                Add New Profile
            </a>

            <a href="<%= contextPath %>/ProfileServlet?action=list"
               class="nav-btn active">
                View All Profiles
            </a>

        </div>

        <!-- UPDATE SUCCESS MESSAGE -->
        <% if ("updated".equals(status)) { %>

            <div class="alert alert-success" role="status">

                <strong>✓ Success!</strong>

                <p>Profile successfully updated!</p>

            </div>

        <% } %>

        <!-- DELETE SUCCESS MESSAGE -->
        <% if ("deleted".equals(status)) { %>

            <div class="alert alert-success" role="status">

                <strong>✓ Success!</strong>

                <p>Profile successfully deleted!</p>

            </div>

        <% } %>

        <!-- SUMMARY CARD -->
        <div class="summary-card">

            <p>
                <%= searchMode || filterMode
                    ? "Matching Profiles"
                    : "Total Student Profiles" %>
            </p>

            <h2><%= profiles.size() %></h2>

        </div>

        <!-- SEARCH AND FILTER CARD -->
        <div class="card">

            <h2>Search and Filter Profiles</h2>

            <!-- SEARCH FORM -->
            <form action="<%= contextPath %>/ProfileServlet"
                  method="get"
                  class="search-form">

                <input type="hidden"
                       name="action"
                       value="search">

                <div class="form-group">

                    <label for="keyword">
                        Search by Student ID or Name
                    </label>

                    <input type="text"
                           id="keyword"
                           name="keyword"
                           value="<%= keyword %>"
                           placeholder="Enter student ID or name..."
                           maxlength="100"
                           required>

                </div>

                <div class="form-actions">

                    <button type="submit" class="btn">
                        Search Profile
                    </button>

                    <a href="<%= contextPath %>/ProfileServlet?action=list"
                       class="btn-secondary">
                        Reset Search
                    </a>

                </div>

            </form>

            <hr class="section-divider">

            <!-- FILTER FORM -->
            <form action="<%= contextPath %>/ProfileServlet"
                  method="get"
                  class="filter-form">

                <input type="hidden"
                       name="action"
                       value="filter">

                <div class="form-row">

                    <!-- PROGRAMME FILTER -->
                    <div class="form-group">

                        <label for="programme">
                            Filter by Programme
                        </label>

                        <input type="text"
                               id="programme"
                               name="programme"
                               value="<%= programme %>"
                               placeholder="e.g. Computer Science"
                               maxlength="100">

                    </div>

                    <!-- HOBBIES FILTER -->
                    <div class="form-group">

                        <label for="hobbies">
                            Filter by Hobbies
                        </label>

                        <input type="text"
                               id="hobbies"
                               name="hobbies"
                               value="<%= hobbies %>"
                               placeholder="e.g. Gaming"
                               maxlength="255">

                    </div>

                </div>

                <div class="form-actions">

                    <button type="submit" class="btn">
                        Apply Filter
                    </button>

                    <a href="<%= contextPath %>/ProfileServlet?action=list"
                       class="btn-secondary">
                        Clear Filter
                    </a>

                </div>

            </form>

        </div>

        <!-- STUDENT PROFILE TABLE -->
        <div class="card">

            <h2>
                <% if (searchMode) { %>

                    Search Results

                <% } else if (filterMode) { %>

                    Filter Results

                <% } else { %>

                    All Student Profiles

                <% } %>
            </h2>

            <!-- SEARCH INFORMATION -->
            <% if (searchMode) { %>

                <p class="result-info">

                    Search keyword:
                    <strong><%= keyword %></strong>

                </p>

            <% } %>

            <!-- EMPTY RESULT -->
            <% if (profiles.isEmpty()) { %>

                <div class="empty-state">

                    <h3>No Profiles Found</h3>

                    <p>
                        No student profiles match your request.
                    </p>

                    <a href="<%= contextPath %>/ProfileServlet?action=list"
                       class="back-btn">

                        View All Profiles

                    </a>

                </div>

            <% } else { %>

                <p class="result-info">

                    Showing <%= profiles.size() %>
                    student profile(s).

                </p>

                <div class="table-responsive">

                    <table class="profile-table">

                        <thead>

                            <tr>
                                <th>No.</th>
                                <th>Student ID</th>
                                <th>Full Name</th>
                                <th>Programme</th>
                                <th>Email</th>
                                <th>Hobbies</th>
                                <th>Introduction</th>
                                <th>Actions</th>
                            </tr>

                        </thead>

                        <tbody>

                            <%
                                int count = 1;

                                for (ProfileBean profile : profiles) {
                            %>

                            <tr>

                                <td><%= count++ %></td>

                                <td>
                                    <%= escapeHtml(
                                        profile.getStudentID()
                                    ) %>
                                </td>

                                <td>
                                    <%= escapeHtml(
                                        profile.getName()
                                    ) %>
                                </td>

                                <td>
                                    <%= escapeHtml(
                                        profile.getProgramme()
                                    ) %>
                                </td>

                                <td>
                                    <%= escapeHtml(
                                        profile.getEmail()
                                    ) %>
                                </td>

                                <td>
                                    <%= escapeHtml(
                                        profile.getHobbies()
                                    ) %>
                                </td>

                                <td>
                                    <%= escapeHtml(
                                        profile.getIntroduction()
                                    ) %>
                                </td>

                                <!-- ACTION BUTTONS -->
                                <td>

                                    <div class="table-actions">

                                        <!-- EDIT BUTTON -->
                                        <a class="btn-edit"
                                           href="<%= contextPath %>/ProfileServlet?action=edit&amp;studentId=<%= URLEncoder.encode(profile.getStudentID(), "UTF-8") %>">

                                            Edit

                                        </a>

                                        <!-- DELETE FORM -->
                                        <form action="<%= contextPath %>/ProfileServlet"
                                              method="post"
                                              class="delete-form"
                                              onsubmit="return confirm('Are you sure you want to delete this student profile?');">

                                            <input type="hidden"
                                                   name="action"
                                                   value="delete">

                                            <input type="hidden"
                                                   name="studentId"
                                                   value="<%= escapeHtml(profile.getStudentID()) %>">

                                            <button type="submit"
                                                    class="btn-delete">

                                                Delete

                                            </button>

                                        </form>

                                    </div>

                                </td>

                            </tr>

                            <% } %>

                        </tbody>

                    </table>

                </div>

            <% } %>

        </div>

        <!-- FOOTER -->
        <footer>

            CSC584 - Individual Assignment 2

            <p>Student Profile Management System</p>

        </footer>

    </div>

</body>
</html>

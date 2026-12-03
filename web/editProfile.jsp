
<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
    // Retrieve selected profile from Servlet
    ProfileBean profile =
        (ProfileBean) request.getAttribute("profile");

    String contextPath = request.getContextPath();

    // Retrieve validation error
    String error = (String) request.getAttribute("error");

    // Prevent direct access without profile data
    if (profile == null) {
        response.sendRedirect(
            contextPath + "/ProfileServlet?action=list"
        );
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Edit Student Profile | CSC584</title>

    <!-- External CSS -->
    <link rel="stylesheet"
          href="<%= contextPath %>/style.css">

</head>

<body>

    <div class="container">

        <!-- PAGE HEADER -->
        <div class="page-header">

            <h1>Student Profile Management System</h1>

            <p>Update existing student profile information.</p>

        </div>

        <!-- NAVIGATION -->
        <div class="navigation">

            <a href="<%= contextPath %>/index.jsp"
               class="nav-btn">
                Add New Profile
            </a>

            <a href="<%= contextPath %>/ProfileServlet?action=list"
               class="nav-btn">
                View All Profiles
            </a>

        </div>

        <!-- ERROR NOTIFICATION -->
        <% if (error != null && !error.isEmpty()) { %>

            <div class="alert alert-error" role="alert">

                <strong>Unable to Update Profile</strong>

                <p><%= escapeHtml(error) %></p>

            </div>

        <% } %>

        <!-- EDIT PROFILE CARD -->
        <div class="card">

            <h2>Edit Student Profile</h2>

            <p class="form-description">
                Update the information below and save
                your changes.
            </p>

            <!-- EDIT FORM -->
            <form action="<%= contextPath %>/ProfileServlet"
                  method="post"
                  accept-charset="UTF-8">

                <!-- SERVLET ACTION -->
                <input type="hidden"
                       name="action"
                       value="update">

                <!-- FULL NAME -->
                <div class="form-group">

                    <label for="name">Full Name</label>

                    <input type="text"
                           id="name"
                           name="name"
                           value="<%= escapeHtml(profile.getName()) %>"
                           maxlength="100"
                           required>

                </div>

                <!-- STUDENT ID AND PROGRAMME -->
                <div class="form-row">

                    <!-- STUDENT ID -->
                    <div class="form-group">

                        <label for="studentId">
                            Student ID
                        </label>

                        <input type="text"
                               id="studentId"
                               name="studentId"
                               value="<%= escapeHtml(profile.getStudentID()) %>"
                               maxlength="20"
                               class="readonly-input"
                               readonly
                               required>

                        <small class="field-hint">
                            Student ID cannot be changed.
                        </small>

                    </div>

                    <!-- PROGRAMME -->
                    <div class="form-group">

                        <label for="programme">
                            Programme
                        </label>

                        <input type="text"
                               id="programme"
                               name="programme"
                               value="<%= escapeHtml(profile.getProgramme()) %>"
                               maxlength="100"
                               required>

                    </div>

                </div>

                <!-- EMAIL -->
                <div class="form-group">

                    <label for="email">
                        Email Address
                    </label>

                    <input type="email"
                           id="email"
                           name="email"
                           value="<%= escapeHtml(profile.getEmail()) %>"
                           maxlength="100"
                           required>

                </div>

                <!-- HOBBIES -->
                <div class="form-group">

                    <label for="hobbies">
                        Hobbies
                    </label>

                    <input type="text"
                           id="hobbies"
                           name="hobbies"
                           value="<%= escapeHtml(profile.getHobbies()) %>"
                           maxlength="255"
                           required>

                </div>

                <!-- SELF INTRODUCTION -->
                <div class="form-group">

                    <label for="introduction">
                        Short Self-Introduction
                    </label>

                    <textarea id="introduction"
                              name="introduction"
                              rows="5"
                              maxlength="500"
                              required><%= escapeHtml(profile.getIntroduction()) %></textarea>

                    <small class="field-hint">
                        Maximum 500 characters.
                    </small>

                </div>

                <!-- FORM ACTIONS -->
                <div class="form-actions">

                    <button type="submit" class="btn">
                        Save Changes
                    </button>

                    <button type="reset"
                            class="btn-secondary">
                        Reset Changes
                    </button>

                    <a href="<%= contextPath %>/ProfileServlet?action=list"
                       class="btn-secondary">
                        Cancel
                    </a>

                </div>

            </form>

        </div>

        <!-- FOOTER -->
        <footer>

            CSC584 - Individual Assignment 2

            <p>Student Profile Management System</p>

        </footer>

    </div>

</body>
</html>

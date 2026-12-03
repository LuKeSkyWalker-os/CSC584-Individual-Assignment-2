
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
    // Retrieve ProfileBean from Servlet
    ProfileBean profile =
        (ProfileBean) request.getAttribute("profile");

    // Prevent direct access without profile data
    if (profile == null) {
        response.sendRedirect(
            request.getContextPath() + "/index.jsp"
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

    <title>Student Profile | CSC584</title>

    <!-- External CSS -->
    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/style.css">
</head>

<body>

    <div class="container">

        <!-- PAGE HEADER -->
        <div class="page-header">

            <h1>Student Profile Management System</h1>

            <p>Student Profile Details</p>

        </div>

        <!-- NAVIGATION -->
        <div class="navigation">

            <a href="<%= request.getContextPath() %>/index.jsp"
               class="nav-btn">
                Add New Profile
            </a>

            <a href="<%= request.getContextPath() %>/ProfileServlet?action=list"
               class="nav-btn">
                View All Profiles
            </a>

        </div>

        <!-- SUCCESS MESSAGE -->
        <% if (request.getAttribute("message") != null) { %>

            <div class="alert alert-success" role="status">

                <strong>✓ Success!</strong>

                <p>
                    <%= escapeHtml(
                        request.getAttribute("message")
                    ) %>
                </p>

            </div>

        <% } %>

        <!-- PROFILE CARD -->
        <div class="card">

            <!-- PROFILE HEADER -->
            <div class="profile-header">

                <div class="profile-avatar">
                    👤
                </div>

                <h2>
                    <%= escapeHtml(profile.getName()) %>
                </h2>

                <p>
                    <%= escapeHtml(profile.getProgramme()) %>
                </p>

            </div>

            <!-- PERSONAL INFORMATION -->
            <h3 class="profile-section-title">
                Personal Information
            </h3>

            <!-- FULL NAME -->
            <div class="profile-detail">

                <strong>Full Name</strong>

                <span>
                    <%= escapeHtml(profile.getName()) %>
                </span>

            </div>

            <!-- STUDENT ID -->
            <div class="profile-detail">

                <strong>Student ID</strong>

                <span>
                    <%= escapeHtml(profile.getStudentID()) %>
                </span>

            </div>

            <!-- PROGRAMME -->
            <div class="profile-detail">

                <strong>Programme</strong>

                <span>
                    <%= escapeHtml(profile.getProgramme()) %>
                </span>

            </div>

            <!-- EMAIL -->
            <div class="profile-detail">

                <strong>Email Address</strong>

                <span>
                    <%= escapeHtml(profile.getEmail()) %>
                </span>

            </div>

            <!-- ABOUT ME SECTION -->
            <h3 class="profile-section-title"
                style="margin-top: 30px;">

                About Me

            </h3>

            <!-- HOBBIES -->
            <div class="about-box">

                <h3>🎯 My Hobbies</h3>

                <p>
                    <%= escapeHtml(profile.getHobbies()) %>
                </p>

            </div>

            <!-- SELF INTRODUCTION -->
            <div class="about-box">

                <h3>💬 Self-Introduction</h3>

                <p>
                    <%= escapeHtml(profile.getIntroduction()) %>
                </p>

            </div>

            <!-- ACTION BUTTONS -->
            <div class="form-actions">

                <a href="<%= request.getContextPath() %>/index.jsp"
                   class="back-btn">

                    + Add New Profile

                </a>

                <a href="<%= request.getContextPath() %>/ProfileServlet?action=list"
                   class="btn-secondary">

                    View All Profiles

                </a>

            </div>

        </div>

        <!-- FOOTER -->
        <footer>

            CSC584 - Individual Assignment 2

            <p>Student Profile Management System</p>

        </footer>

    </div>

</body>
</html>

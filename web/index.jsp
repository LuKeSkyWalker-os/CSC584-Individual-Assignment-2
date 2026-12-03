
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.csc584.ProfileBean"%>

<%!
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
    ProfileBean profile =
        (ProfileBean) request.getAttribute("profile");

    if (profile == null) {
        profile = new ProfileBean();
    }

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Add New Profile | CSC584</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/style.css">
</head>

<body>

    <div class="container">

        <!-- PAGE HEADER -->
        <div class="page-header">

            <h1>Student Profile Management System</h1>

            <p>
                Create, view and manage student profiles
                easily in one place.
            </p>

        </div>

        <!-- NAVIGATION -->
        <div class="navigation">

            <a href="<%= request.getContextPath() %>/index.jsp"
               class="nav-btn active">
                Add New Profile
            </a>

            <a href="<%= request.getContextPath() %>/ProfileServlet?action=list"
               class="nav-btn">
                View All Profiles
            </a>

        </div>

        <!-- ERROR NOTIFICATION -->
        <% if (error != null && !error.isEmpty()) { %>

            <div class="alert alert-error" role="alert">

                <strong>Unable to Save Profile</strong>

                <p><%= escapeHtml(error) %></p>

            </div>

        <% } %>

        <!-- PROFILE FORM -->
        <div class="card">

            <h2>Create New Profile</h2>

            <p class="form-description">
                Please complete all required fields below
                to register a new student profile.
            </p>

            <form action="<%= request.getContextPath() %>/ProfileServlet"
                  method="post">

                <input type="hidden"
                       name="action"
                       value="insert">

                <!-- FULL NAME -->
                <div class="form-group">

                    <label for="name">Full Name</label>

                    <input type="text"
                           id="name"
                           name="name"
                           value="<%= escapeHtml(profile.getName()) %>"
                           placeholder="Enter your full name"
                           maxlength="100"
                           required>

                </div>

                <!-- STUDENT ID AND PROGRAMME -->
                <div class="form-row">

                    <div class="form-group">

                        <label for="studentId">
                            Student ID
                        </label>

                        <input type="text"
                               id="studentId"
                               name="studentId"
                               value="<%= escapeHtml(profile.getStudentID()) %>"
                               placeholder="Enter your student ID"
                               maxlength="20"
                               required>

                    </div>

                    <div class="form-group">

                        <label for="programme">
                            Programme
                        </label>

                        <input type="text"
                               id="programme"
                               name="programme"
                               value="<%= escapeHtml(profile.getProgramme()) %>"
                               placeholder="Enter your programme"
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
                           placeholder="example@student.uitm.edu.my"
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
                           placeholder="e.g. Gaming, Coding, Reading"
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
                              placeholder="Tell us a little about yourself..."
                              required><%= escapeHtml(profile.getIntroduction()) %></textarea>

                    <small>
                        Maximum 500 characters.
                    </small>

                </div>

                <!-- FORM ACTIONS -->
                <div class="form-actions">

                    <button type="submit" class="btn">
                        Save Profile
                    </button>

                    <a href="<%= request.getContextPath() %>/index.jsp"
                       class="btn-secondary">
                        Clear Form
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

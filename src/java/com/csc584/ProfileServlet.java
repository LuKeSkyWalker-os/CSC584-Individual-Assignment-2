
package com.csc584;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ProfileDAO profileDAO = new ProfileDAO();

    // Handle GET requests
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {

                case "list":
                    listProfiles(request, response);
                    break;

                case "search":
                    searchProfiles(request, response);
                    break;

                case "edit":
                    showEditForm(request, response);
                    break;

                case "filter":
                    filterProfiles(request, response);
                    break;

                default:
                    response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid action."
                    );
                    break;
            }

        } catch (SQLException e) {
            handleDatabaseError(e, response);
        }
    }

    // Handle POST requests
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if (action == null) {
            action = "insert";
        }

        try {
            switch (action) {

                case "insert":
                    insertProfile(request, response);
                    break;

                case "update":
                    updateProfile(request, response);
                    break;

                case "delete":
                    deleteProfile(request, response);
                    break;

                default:
                    response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid action."
                    );
                    break;
            }

        } catch (SQLException e) {
            handleDatabaseError(e, response);
        }
    }

    // 1. INSERT NEW PROFILE
    private void insertProfile(HttpServletRequest request,
                               HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        ProfileBean profile = getProfileFromRequest(request);

        // Validate input
        String validationError = validateProfile(profile);

        if (validationError != null) {

            showFormError(
                request,
                response,
                profile,
                validationError,
                "/index.jsp",
                HttpServletResponse.SC_BAD_REQUEST
            );

            return;
        }

        // Check duplicate Student ID
        if (profileDAO.getProfileById(
                profile.getStudentID()) != null) {

            showFormError(
                request,
                response,
                profile,
                "Student ID already exists. Please enter a different Student ID.",
                "/index.jsp",
                HttpServletResponse.SC_CONFLICT
            );

            return;
        }

        try {

            if (profileDAO.insertProfile(profile)) {

                request.setAttribute("profile", profile);

                request.setAttribute(
                    "message",
                    "Profile successfully saved!"
                );

                request.getRequestDispatcher("/profile.jsp")
                       .forward(request, response);

            } else {

                showFormError(
                    request,
                    response,
                    profile,
                    "Unable to save profile. Please try again.",
                    "/index.jsp",
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR
                );
            }

        } catch (SQLException e) {

            // Handle duplicate primary key
            if ("23505".equals(e.getSQLState())) {

                showFormError(
                    request,
                    response,
                    profile,
                    "Student ID already exists. Please enter a different Student ID.",
                    "/index.jsp",
                    HttpServletResponse.SC_CONFLICT
                );

            } else {

                getServletContext().log(
                    "Unable to insert profile.", e
                );

                showFormError(
                    request,
                    response,
                    profile,
                    "A database error occurred. Please try again.",
                    "/index.jsp",
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR
                );
            }
        }
    }

    // 2. DISPLAY ALL PROFILES
    private void listProfiles(HttpServletRequest request,
                              HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        List<ProfileBean> profiles =
                profileDAO.getAllProfiles();

        request.setAttribute("profiles", profiles);

        request.getRequestDispatcher("/viewProfiles.jsp")
               .forward(request, response);
    }

    // 3. SEARCH PROFILE
    private void searchProfiles(HttpServletRequest request,
                                HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        String keyword = clean(
            request.getParameter("keyword")
        );

        List<ProfileBean> profiles =
                profileDAO.searchProfiles(keyword);

        request.setAttribute("profiles", profiles);
        request.setAttribute("keyword", keyword);
        request.setAttribute("searchMode", true);

        request.getRequestDispatcher("/viewProfiles.jsp")
               .forward(request, response);
    }

    // 4. DISPLAY EDIT FORM
    private void showEditForm(HttpServletRequest request,
                              HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        String studentID = clean(
            request.getParameter("studentId")
        );

        ProfileBean profile =
                profileDAO.getProfileById(studentID);

        if (profile == null) {

            response.sendError(
                HttpServletResponse.SC_NOT_FOUND,
                "Profile not found."
            );

            return;
        }

        request.setAttribute("profile", profile);

        request.getRequestDispatcher("/editProfile.jsp")
               .forward(request, response);
    }

    // 5. UPDATE PROFILE
    private void updateProfile(HttpServletRequest request,
                               HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        ProfileBean profile = getProfileFromRequest(request);

        // Validate input
        String validationError = validateProfile(profile);

        if (validationError != null) {

            showFormError(
                request,
                response,
                profile,
                validationError,
                "/editProfile.jsp",
                HttpServletResponse.SC_BAD_REQUEST
            );

            return;
        }

        if (profileDAO.updateProfile(profile)) {

            response.sendRedirect(
                request.getContextPath()
                + "/ProfileServlet?action=list&status=updated"
            );

        } else {

            response.sendError(
                HttpServletResponse.SC_NOT_FOUND,
                "Profile not found."
            );
        }
    }

    // 6. DELETE PROFILE
    private void deleteProfile(HttpServletRequest request,
                               HttpServletResponse response)
            throws SQLException, IOException {

        String studentID = clean(
            request.getParameter("studentId")
        );

        if (studentID.isEmpty()) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Student ID is required."
            );

            return;
        }

        if (profileDAO.deleteProfile(studentID)) {

            response.sendRedirect(
                request.getContextPath()
                + "/ProfileServlet?action=list&status=deleted"
            );

        } else {

            response.sendError(
                HttpServletResponse.SC_NOT_FOUND,
                "Profile not found."
            );
        }
    }

    // 7. FILTER PROFILES
    private void filterProfiles(HttpServletRequest request,
                                HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        String programme = clean(
            request.getParameter("programme")
        );

        String hobbies = clean(
            request.getParameter("hobbies")
        );

        List<ProfileBean> profiles =
                profileDAO.filterProfiles(programme, hobbies);

        request.setAttribute("profiles", profiles);
        request.setAttribute("programme", programme);
        request.setAttribute("hobbies", hobbies);
        request.setAttribute("filterMode", true);

        request.getRequestDispatcher("/viewProfiles.jsp")
               .forward(request, response);
    }

    // Convert HTML form data into JavaBean
    private ProfileBean getProfileFromRequest(
            HttpServletRequest request) {

        ProfileBean profile = new ProfileBean();

        profile.setStudentID(
            clean(request.getParameter("studentId"))
        );

        profile.setName(
            clean(request.getParameter("name"))
        );

        profile.setProgramme(
            clean(request.getParameter("programme"))
        );

        profile.setEmail(
            clean(request.getParameter("email"))
        );

        profile.setHobbies(
            clean(request.getParameter("hobbies"))
        );

        profile.setIntroduction(
            clean(request.getParameter("introduction"))
        );

        return profile;
    }

    // Validate profile information
    private String validateProfile(ProfileBean profile) {

        // Check required fields
        if (profile.getStudentID().isEmpty()
                || profile.getName().isEmpty()
                || profile.getProgramme().isEmpty()
                || profile.getEmail().isEmpty()
                || profile.getHobbies().isEmpty()
                || profile.getIntroduction().isEmpty()) {

            return "Please complete all required fields.";
        }

        // Check database column limits
        if (profile.getStudentID().length() > 20) {
            return "Student ID must not exceed 20 characters.";
        }

        if (profile.getName().length() > 100) {
            return "Full name must not exceed 100 characters.";
        }

        if (profile.getProgramme().length() > 100) {
            return "Programme must not exceed 100 characters.";
        }

        if (profile.getEmail().length() > 100) {
            return "Email must not exceed 100 characters.";
        }

        if (profile.getHobbies().length() > 255) {
            return "Hobbies must not exceed 255 characters.";
        }

        if (profile.getIntroduction().length() > 500) {
            return "Self-introduction must not exceed 500 characters.";
        }

        // Validate email format
        if (!profile.getEmail().matches(
                "^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {

            return "Please enter a valid email address.";
        }

        return null;
    }

    // Display error and preserve form data
    private void showFormError(
            HttpServletRequest request,
            HttpServletResponse response,
            ProfileBean profile,
            String error,
            String page,
            int status)
            throws ServletException, IOException {

        request.setAttribute("profile", profile);
        request.setAttribute("error", error);

        response.setStatus(status);

        request.getRequestDispatcher(page)
               .forward(request, response);
    }

    // Remove unnecessary whitespace
    private String clean(String value) {
        return value == null ? "" : value.trim();
    }

    // Handle database errors
    private void handleDatabaseError(
            SQLException e,
            HttpServletResponse response)
            throws IOException {

        getServletContext().log(
            "Database operation failed.", e
        );

        response.sendError(
            HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
            "A database error occurred. Please try again."
        );
    }
}

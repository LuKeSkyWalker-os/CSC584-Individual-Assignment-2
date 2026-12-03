
package com.csc584;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

public class ProfileDAO {

    // Get database connection
    private Connection getConnection() throws SQLException {
        try {
            InitialContext context = new InitialContext();

            DataSource ds = (DataSource) context.lookup(
                "java:comp/env/jdbc/StudentProfilesDB"
            );

            return ds.getConnection();

        } catch (NamingException e) {
            throw new SQLException("Database connection failed.", e);
        }
    }

    // 1. INSERT PROFILE
    public boolean insertProfile(ProfileBean profile)
            throws SQLException {

        String sql = "INSERT INTO APP.PROFILE "
                + "(studentID, name, programme, email, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());

            return ps.executeUpdate() > 0;
        }
    }

    // 2. RETRIEVE ALL PROFILES
    public List<ProfileBean> getAllProfiles()
            throws SQLException {

        List<ProfileBean> profiles = new ArrayList<>();

        String sql = "SELECT * FROM APP.PROFILE "
                + "ORDER BY studentID";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                profiles.add(mapProfile(rs));
            }
        }

        return profiles;
    }

    // 3. GET PROFILE BY STUDENT ID
    public ProfileBean getProfileById(String studentID)
            throws SQLException {

        String sql = "SELECT * FROM APP.PROFILE "
                + "WHERE studentID = ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, studentID);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return mapProfile(rs);
                }
            }
        }

        return null;
    }

    // 4. SEARCH PROFILE BY STUDENT ID OR NAME
    public List<ProfileBean> searchProfiles(String keyword)
            throws SQLException {

        List<ProfileBean> profiles = new ArrayList<>();

        String sql = "SELECT * FROM APP.PROFILE "
                + "WHERE LOWER(studentID) LIKE LOWER(?) "
                + "OR LOWER(name) LIKE LOWER(?) "
                + "ORDER BY studentID";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    profiles.add(mapProfile(rs));
                }
            }
        }

        return profiles;
    }

    // 5. UPDATE PROFILE
    public boolean updateProfile(ProfileBean profile)
            throws SQLException {

        String sql = "UPDATE APP.PROFILE SET "
                + "name = ?, programme = ?, email = ?, "
                + "hobbies = ?, introduction = ? "
                + "WHERE studentID = ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, profile.getName());
            ps.setString(2, profile.getProgramme());
            ps.setString(3, profile.getEmail());
            ps.setString(4, profile.getHobbies());
            ps.setString(5, profile.getIntroduction());
            ps.setString(6, profile.getStudentID());

            return ps.executeUpdate() > 0;
        }
    }

    // 6. DELETE PROFILE
    public boolean deleteProfile(String studentID)
            throws SQLException {

        String sql = "DELETE FROM APP.PROFILE "
                + "WHERE studentID = ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, studentID);

            return ps.executeUpdate() > 0;
        }
    }

    // 7. FILTER BY PROGRAMME AND/OR HOBBIES
    public List<ProfileBean> filterProfiles(
            String programme, String hobbies)
            throws SQLException {

        List<ProfileBean> profiles = new ArrayList<>();

        String sql = "SELECT * FROM APP.PROFILE "
                + "WHERE LOWER(programme) LIKE LOWER(?) "
                + "AND LOWER(hobbies) LIKE LOWER(?) "
                + "ORDER BY studentID";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + programme + "%");
            ps.setString(2, "%" + hobbies + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    profiles.add(mapProfile(rs));
                }
            }
        }

        return profiles;
    }

    // Convert ResultSet into ProfileBean object
    private ProfileBean mapProfile(ResultSet rs)
            throws SQLException {

        ProfileBean profile = new ProfileBean();

        profile.setStudentID(rs.getString("studentID"));
        profile.setName(rs.getString("name"));
        profile.setProgramme(rs.getString("programme"));
        profile.setEmail(rs.getString("email"));
        profile.setHobbies(rs.getString("hobbies"));
        profile.setIntroduction(rs.getString("introduction"));

        return profile;
    }
}

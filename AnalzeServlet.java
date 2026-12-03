 package com.smartresume.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.sql.Connection;
import java.sql.PreparedStatement;
import com.smartresume.util.DBConnection;

import com.smartresume.util.PDFReader;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/AnalyzeServlet")
@MultipartConfig
public class AnalyzeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Part resume = request.getPart("resume");

        String jobDescription =
                request.getParameter("jobDescription");

        if (resume == null || resume.getSize() == 0 ||
                jobDescription == null ||
                jobDescription.trim().isEmpty()) {

            response.getWriter().println(
                "Please upload resume and enter job description.");
            return;
        }

        try {
            String resumeText =
                    PDFReader.extractText(resume.getInputStream());

            String resumeLower = resumeText.toLowerCase();
            String jobLower = jobDescription.toLowerCase();

            String[] skills = {
                "java", "html", "css", "javascript",
                "sql", "spring boot", "jdbc"
            };

            List<String> matched = new ArrayList<>();
            List<String> missing = new ArrayList<>();

            for (String skill : skills) {
                if (jobLower.contains(skill)) {
                    if (resumeLower.contains(skill)) {
                        matched.add(skill);
                    } else {
                        missing.add(skill);
                    }
                }
            }

            int total = matched.size() + missing.size();

            double percentage = total == 0 ? 0 :
                    (matched.size() * 100.0) / total;

            String suggestions = missing.isEmpty()
                    ? "Good! Keep improving your technical skills."
                    : "Improve these skills: " + String.join(", ", missing);

            request.setAttribute("matchPercentage",
                    String.format("%.0f", percentage));

            request.setAttribute("matchedSkills",
                    String.join(", ", matched));

            request.setAttribute("missingSkills",
                    String.join(", ", missing));

            request.setAttribute("suggestions", suggestions);
            String sql = "INSERT INTO analysis "
                    + "(student_id, match_percentage, matched_skills, missing_skills, suggestions) "
                    + "VALUES (?, ?, ?, ?, ?)";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                Object studentId = request.getSession().getAttribute("studentId");

                if (studentId != null) {
                    ps.setInt(1, (Integer) studentId);
                    ps.setDouble(2, percentage);
                    ps.setString(3, String.join(", ", matched));
                    ps.setString(4, String.join(", ", missing));
                    ps.setString(5, suggestions);
                    ps.executeUpdate();
                }
            }

            request.getRequestDispatcher("result.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println(
                    "Resume analysis failed: " + e.getMessage());
        }
    }
}

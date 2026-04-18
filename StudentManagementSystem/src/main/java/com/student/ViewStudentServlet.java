package com.student;

import java.io.*;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/view")
public class ViewStudentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> list = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/studentdb", "root", "");

            PreparedStatement ps = con.prepareStatement("SELECT * FROM students");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] s = new String[4];

                s[0] = rs.getString("id");
                s[1] = rs.getString("name");
                s[2] = rs.getString("course");
                s[3] = rs.getString("marks");

                list.add(s);
            }

            request.setAttribute("studentList", list);
            request.getRequestDispatcher("view.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
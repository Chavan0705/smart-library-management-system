package com.library.controller;

import com.library.dao.BookDAO;
import com.library.dao.UserDAO;
import com.library.dao.IssueBookDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final BookDAO bookDAO = new BookDAO();
    private final UserDAO userDAO = new UserDAO();
    private final IssueBookDAO issueBookDAO = new IssueBookDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int totalBooks = bookDAO.getAllBooks().size();
        int totalUsers = userDAO.getAllUsers().size();
        long issuedCount = issueBookDAO.countIssued();
        long returnedCount = issueBookDAO.countReturned();
        var pendingFines = issueBookDAO.totalPendingFines();

        req.setAttribute("totalBooks", totalBooks);
        req.setAttribute("totalUsers", totalUsers);
        req.setAttribute("issuedCount", issuedCount);
        req.setAttribute("returnedCount", returnedCount);
        req.setAttribute("pendingFines", pendingFines);

        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }
}

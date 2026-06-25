package com.library.controller;

import com.library.dao.IssueBookDAO;
import com.library.dao.UserDAO;
import com.library.dao.BookDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/issueBook")
public class IssueBookServlet extends HttpServlet {

    private final IssueBookDAO issueBookDAO = new IssueBookDAO();
    private final UserDAO userDAO = new UserDAO();
    private final BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("users", userDAO.getAllUsers());
        req.setAttribute("books", bookDAO.getAllBooks());
        req.setAttribute("issuedList", issueBookDAO.getCurrentlyIssued());
        req.getRequestDispatcher("/issueBook.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int userId = Integer.parseInt(req.getParameter("userId"));
        int bookId = Integer.parseInt(req.getParameter("bookId"));
        int loanDays = 14; // default loan period, could be a form field

        boolean success = issueBookDAO.issueBook(userId, bookId, loanDays);
        req.setAttribute("message", success ? "Book issued successfully." : "Book not available.");
        doGet(req, resp);
    }
}

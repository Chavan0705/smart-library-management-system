package com.library.controller;

import com.library.dao.IssueBookDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/returnBook")
public class ReturnBookServlet extends HttpServlet {

    private final IssueBookDAO issueBookDAO = new IssueBookDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("issuedList", issueBookDAO.getCurrentlyIssued());
        req.getRequestDispatcher("/returnBook.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int issuedBookId = Integer.parseInt(req.getParameter("issuedBookId"));
        BigDecimal fine = issueBookDAO.returnBook(issuedBookId);
        req.setAttribute("message", "Book returned. Fine charged: ₹" + fine);
        doGet(req, resp);
    }
}

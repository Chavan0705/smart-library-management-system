package com.library.controller;

import com.library.dao.UserDAO;
import com.library.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/users")
public class UserServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "delete":
                userDAO.deleteUser(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect("users?action=list");
                return;
            case "edit":
                User user = userDAO.getUserById(Integer.parseInt(req.getParameter("id")));
                req.setAttribute("user", user);
                req.setAttribute("users", userDAO.getAllUsers());
                req.getRequestDispatcher("/users.jsp").forward(req, resp);
                return;
            default:
                req.setAttribute("users", userDAO.getAllUsers());
                req.getRequestDispatcher("/users.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idStr = req.getParameter("id");
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");

        if (idStr != null && !idStr.isEmpty()) {
            // Update
            User user = userDAO.getUserById(Integer.parseInt(idStr));
            if (user != null) {
                user.setName(name);
                user.setEmail(email);
                user.setPhone(phone);
                user.setAddress(address);
                userDAO.updateUser(user);
            }
        } else {
            // Create
            User user = new User(name, email, phone, address);
            userDAO.addUser(user);
        }
        resp.sendRedirect("users?action=list");
    }
}

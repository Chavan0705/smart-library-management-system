package com.library.controller;

import com.library.dao.BookDAO;
import com.library.entity.Book;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/books")
public class BookServlet extends HttpServlet {

    private final BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "delete":
                bookDAO.deleteBook(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect("books?action=list");
                return;
            case "edit":
                Book book = bookDAO.getBookById(Integer.parseInt(req.getParameter("id")));
                req.setAttribute("book", book);
                req.setAttribute("books", bookDAO.getAllBooks());
                req.getRequestDispatcher("/books.jsp").forward(req, resp);
                return;
            case "search":
                String keyword = req.getParameter("keyword");
                req.setAttribute("books", bookDAO.searchBooks(keyword));
                req.setAttribute("searchTerm", keyword);
                req.getRequestDispatcher("/books.jsp").forward(req, resp);
                return;
            default:
                req.setAttribute("books", bookDAO.getAllBooks());
                req.getRequestDispatcher("/books.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idStr = req.getParameter("id");
        String title = req.getParameter("title");
        String author = req.getParameter("author");
        String isbn = req.getParameter("isbn");
        String category = req.getParameter("category");
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        if (idStr != null && !idStr.isEmpty()) {
            Book book = bookDAO.getBookById(Integer.parseInt(idStr));
            if (book != null) {
                book.setTitle(title);
                book.setAuthor(author);
                book.setIsbn(isbn);
                book.setCategory(category);
                book.setQuantity(quantity);
                bookDAO.updateBook(book);
            }
        } else {
            Book book = new Book(title, author, isbn, category, quantity);
            bookDAO.addBook(book);
        }
        resp.sendRedirect("books?action=list");
    }
}

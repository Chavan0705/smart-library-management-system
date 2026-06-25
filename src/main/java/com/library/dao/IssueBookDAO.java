package com.library.dao;

import com.library.entity.IssuedBook;
import com.library.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;

public class IssueBookDAO {

    private static final BigDecimal FINE_PER_DAY = new BigDecimal("10.00");
    private final BookDAO bookDAO = new BookDAO();

    // Issue a book — checks availability, creates record, decrements stock
    public boolean issueBook(int userId, int bookId, int loanDays) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();

            com.library.entity.Book book = session.get(com.library.entity.Book.class, bookId);
            if (book == null || book.getQuantity() <= 0) {
                tx.rollback();
                return false; // not available
            }

            com.library.entity.User user = session.get(com.library.entity.User.class, userId);
            if (user == null) {
                tx.rollback();
                return false;
            }

            IssuedBook issuedBook = new IssuedBook();
            issuedBook.setUser(user);
            issuedBook.setBook(book);
            issuedBook.setIssueDate(LocalDate.now());
            issuedBook.setDueDate(LocalDate.now().plusDays(loanDays));
            issuedBook.setStatus("ISSUED");

            session.save(issuedBook);

            book.setQuantity(book.getQuantity() - 1);
            session.update(book);

            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    // Return a book — calculates fine, updates stock, marks record returned
    public BigDecimal returnBook(int issuedBookId) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();

            IssuedBook issuedBook = session.get(IssuedBook.class, issuedBookId);
            if (issuedBook == null || "RETURNED".equals(issuedBook.getStatus())) {
                tx.rollback();
                return BigDecimal.ZERO;
            }

            LocalDate today = LocalDate.now();
            issuedBook.setReturnDate(today);

            BigDecimal fine = calculateFine(issuedBook.getDueDate(), today);
            issuedBook.setFine(fine);
            issuedBook.setStatus("RETURNED");

            session.update(issuedBook);

            // restock the book
            com.library.entity.Book book = issuedBook.getBook();
            book.setQuantity(book.getQuantity() + 1);
            session.update(book);

            tx.commit();
            return fine;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    // Core fine logic: ₹10/day after due date, 0 if on time
    public static BigDecimal calculateFine(LocalDate dueDate, LocalDate returnDate) {
        long daysLate = ChronoUnit.DAYS.between(dueDate, returnDate);
        if (daysLate <= 0) return BigDecimal.ZERO;
        return FINE_PER_DAY.multiply(BigDecimal.valueOf(daysLate));
    }

    public List<IssuedBook> getAllIssuedBooks() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<IssuedBook> query = session.createQuery(
                "FROM IssuedBook ib ORDER BY ib.issueDate DESC", IssuedBook.class);
            return query.list();
        }
    }

    public List<IssuedBook> getCurrentlyIssued() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<IssuedBook> query = session.createQuery(
                "FROM IssuedBook ib WHERE ib.status = 'ISSUED' ORDER BY ib.dueDate", IssuedBook.class);
            return query.list();
        }
    }

    public List<IssuedBook> getHistoryForUser(int userId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<IssuedBook> query = session.createQuery(
                "FROM IssuedBook ib WHERE ib.user.id = :uid ORDER BY ib.issueDate DESC", IssuedBook.class);
            query.setParameter("uid", userId);
            return query.list();
        }
    }

    // Dashboard stats
    public long countIssued() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(ib) FROM IssuedBook ib WHERE ib.status = 'ISSUED'", Long.class);
            return query.uniqueResult();
        }
    }

    public long countReturned() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery(
                "SELECT COUNT(ib) FROM IssuedBook ib WHERE ib.status = 'RETURNED'", Long.class);
            return query.uniqueResult();
        }
    }

    public BigDecimal totalPendingFines() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // Pending = fine on currently overdue, unreturned books, computed live
            Query<IssuedBook> query = session.createQuery(
                "FROM IssuedBook ib WHERE ib.status = 'ISSUED' AND ib.dueDate < CURRENT_DATE", IssuedBook.class);
            List<IssuedBook> overdue = query.list();
            BigDecimal total = BigDecimal.ZERO;
            for (IssuedBook ib : overdue) {
                total = total.add(calculateFine(ib.getDueDate(), LocalDate.now()));
            }
            return total;
        }
    }
}

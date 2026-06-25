package com.library.dao;

import com.library.entity.Admin;
import com.library.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.query.Query;
import org.mindrot.jbcrypt.BCrypt;

public class AdminDAO {

    public boolean validateLogin(String username, String plainPassword) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Admin> query = session.createQuery(
                "FROM Admin WHERE username = :u", Admin.class);
            query.setParameter("u", username);
            Admin admin = query.uniqueResultOptional().orElse(null);
            if (admin == null) return false;
            return BCrypt.checkpw(plainPassword, admin.getPassword());
        }
    }
}

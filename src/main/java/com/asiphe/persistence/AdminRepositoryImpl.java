package com.asiphe.persistence;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.asiphe.model.admin;
import com.asiphe.util.HibernateUtil;

public class AdminRepositoryImpl implements AdminRepository {

	@Override
	public admin login(String username, String password) {
		Transaction tx = null;
		admin admin = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			String hql = "FROM admin a WHERE a.username = :username AND a.password = :password";

			admin = session.createQuery(hql, admin.class).setParameter("username", username)
					.setParameter("password", password).uniqueResult();

			tx.commit();
		} catch (Exception e) {
			if (tx != null) {
				tx.rollback();
			}
			throw new RuntimeException("Error occured while logginh you in", e);
		}
		return admin;
	}

}

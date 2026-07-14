package com.asiphe.persistence;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.asiphe.model.Subject;
import com.asiphe.util.HibernateUtil;

public class SubjectRepositoryImpl implements SubjectRepository {

	@Override
	public void save(Subject subject) {
		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			session.persist(subject);
			tx.commit();
			System.out.println("Subject saved using Hibernate");
		} catch (Exception e) {
			e.printStackTrace();

			if (tx != null && tx.isActive()) {
				try {
					tx.rollback();
				} catch (Exception ex) {
					ex.printStackTrace();
				}
			}
		}
	}

	@Override
	public void update(Subject subject) {
		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			session.merge(subject);
			tx.commit();

			System.out.println("Subject saved using Hibernate");
		} catch (Exception e) {
			e.printStackTrace();

			if (tx != null && tx.isActive()) {
				try {
					tx.rollback();
				} catch (Exception ex) {
					ex.printStackTrace();
				}
			}
		}
	}

	@Override
	public void delete(Long id) {
		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			Subject subject = session.get(Subject.class, id);

			if (subject != null) {
				session.remove(subject);
			}
			tx.commit();
		} catch (Exception e) {
			if (tx != null) {
				tx.rollback();
			}
			throw new RuntimeException("Failed to delete subject", e);
		}

	}

	@Override
	public Subject findById(Long id) {
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			return session.get(Subject.class, id);
		}
	}

	@Override
	public List<Subject> findAll() {
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			return session.createQuery("FROM Subject", Subject.class).list();
		}
	}

}

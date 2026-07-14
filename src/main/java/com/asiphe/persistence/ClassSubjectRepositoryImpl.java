package com.asiphe.persistence;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.asiphe.model.ClassSubject;
import com.asiphe.util.HibernateUtil;

public class ClassSubjectRepositoryImpl implements ClassSubjectRepository {

	@Override
	public void save(ClassSubject classSubject) {
		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			session.persist(classSubject);
			tx.commit();
			System.out.println("ClassSubject saved using Hibernate");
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

			ClassSubject classSubject = session.get(ClassSubject.class, id);

			if (classSubject != null) {
				session.remove(classSubject);
			}
			tx.commit();
		} catch (Exception e) {
			if (tx != null) {
				tx.rollback();
			}
			throw new RuntimeException("Failed to delete ClassSubject", e);
		}
	}

	@Override
	public List<ClassSubject> findAll() {
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			return session.createQuery("FROM ClassSubject", ClassSubject.class).list();
		}
	}

	@Override
	public ClassSubject findById(Long id) {
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			return session.get(ClassSubject.class, id);
		}

	}

}

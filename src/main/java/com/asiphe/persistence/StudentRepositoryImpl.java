package com.asiphe.persistence;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.asiphe.model.Student;
import com.asiphe.util.HibernateUtil;

public class StudentRepositoryImpl implements StudentRepository {

	@Override
	public void save(Student student) {
		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			session.persist(student);
			tx.commit();
			System.out.println("Student saved using Hibernate");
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
	public void update(Student student) {
		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			session.merge(student);
			tx.commit();

			System.out.println("Student updated using Hibernate");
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

			Student student = session.get(Student.class, id);

			if (student != null) {
				session.remove(student);
			}
			tx.commit();
		} catch (Exception e) {
			if (tx != null) {
				tx.rollback();
			}
			throw new RuntimeException("Failed to delete student", e);
		}

	}

	@Override
	public Student findById(Long id) {
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			return session.get(Student.class, id);
		}
	}

	@Override
	public List<Student> findAll() {
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			return session.createQuery("FROM Student", Student.class).list();
		}
	}

}

package com.asiphe.persistence;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.asiphe.model.Teacher;
import com.asiphe.util.HibernateUtil;

public class TeacherRepositoryImpl implements TeacherRepository {

	@Override
	public void save(Teacher teacher) {
		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			session.persist(teacher);
			tx.commit();
			System.out.println("Teacher saved using Hibernate");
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
	public void update(Teacher teacher) {
		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			session.merge(teacher);
			tx.commit();

			System.out.println("Teacher updated using Hibernate");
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

//	@Override
//	public void delete(Long id) {
//		Transaction tx = null;
//
//		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
//			tx = session.beginTransaction();
//
//			Teacher teacher = session.get(Teacher.class, id);
//
//			if (teacher != null) {
//				session.remove(teacher);
//			}
//			tx.commit();
//		} catch (Exception e) {
//			if (tx != null) {
//				tx.rollback();
//			}
//			throw new RuntimeException("Failed to delete student", e);
//		}
//
//	}

	@Override
	public void delete(Long id) {

		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {

			tx = session.beginTransaction();

			Teacher teacher = session.get(Teacher.class, id);

			if (teacher != null) {

				// Delete related teacher assignments first
				session.createMutationQuery("delete from TeacherAssignment ta " + "where ta.teacher.teacherId = :id")
						.setParameter("id", id).executeUpdate();

				// Now delete the teacher
				session.remove(teacher);
			}

			tx.commit();

		} catch (Exception e) {

			if (tx != null) {
				tx.rollback();
			}

			throw new RuntimeException("Failed to delete teacher", e);
		}
	}

	@Override
	public Teacher findById(Long id) {
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			return session.get(Teacher.class, id);
		}
	}

	@Override
	public List<Teacher> findAll() {
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			return session.createQuery("FROM Teacher", Teacher.class).list();
		}
	}

}

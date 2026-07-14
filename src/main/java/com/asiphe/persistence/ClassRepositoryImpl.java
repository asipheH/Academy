package com.asiphe.persistence;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.asiphe.model.SchoolClass;
import com.asiphe.util.HibernateUtil;

public class ClassRepositoryImpl implements ClassRepository {

	@Override
	public void save(SchoolClass schoolClass) {
		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			session.persist(schoolClass);
			tx.commit();
			System.out.println("Class saved using Hibernate");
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
	public void update(SchoolClass schoolClass) {
		Transaction tx = null;

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			tx = session.beginTransaction();

			session.merge(schoolClass);
			tx.commit();

			System.out.println("Class updated using Hibernate");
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

			SchoolClass schoolClass = session.get(SchoolClass.class, id);

			if (schoolClass != null) {
				session.remove(schoolClass);
			}
			tx.commit();
		} catch (Exception e) {
			if (tx != null) {
				tx.rollback();
			}
			throw new RuntimeException("Failed to delete Class", e);
		}

	}

//	@Override
//	public SchoolClass findById(Long id) {
//		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
//			return session.get(SchoolClass.class, id);
//		}
//	}

	@Override
	public SchoolClass findById(Long id) {

		try (Session session = HibernateUtil.getSessionFactory().openSession()) {

			// 1. Fetch class + students only
			SchoolClass schoolClass = session.createQuery("select distinct c " + "from SchoolClass c "
					+ "left join fetch c.students " + "where c.classId = :id", SchoolClass.class).setParameter("id", id)
					.uniqueResult();

			if (schoolClass == null) {
				return null;
			}

			// 2. Load class subjects separately
			session.createQuery("select distinct c " + "from SchoolClass c " + "left join fetch c.classSubject cs "
					+ "left join fetch cs.subject " + "where c.classId = :id", SchoolClass.class).setParameter("id", id)
					.uniqueResult();

			// 3. Load teacher assignments separately
			session.createQuery(
					"select distinct c " + "from SchoolClass c " + "left join fetch c.teacherAssignment ta "
							+ "left join fetch ta.teacher " + "left join fetch ta.subject " + "where c.classId = :id",
					SchoolClass.class).setParameter("id", id).uniqueResult();

			return schoolClass;
		}
	}

	@Override
	public List<SchoolClass> findAll() {
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {

			return session
					.createQuery("select distinct c from SchoolClass c left join fetch c.students", SchoolClass.class)
					.list();
		}
	}

}

package com;

import org.hibernate.HibernateException;
import org.hibernate.Session;
import org.hibernate.Transaction;

import com.asiphe.model.Student;
import com.asiphe.util.HibernateUtil;

public class HibernateTest {

	public static void main(String[] args) {
		Session session = HibernateUtil.getSessionFactory().openSession();
		Transaction transaction = null;

		try {
			transaction = session.beginTransaction();

			// Create new user
//			User user = new User();
//			user.setName("Onele Hashe");
//			user.setEmail("oats@example.com");
//
//			Address address1 = new Address();
//			address1.setStreet("20 Saltriver Street");
//			address1.setCity("CapeTown");
//			address1.setUser(user);
//			user.getAddresses().add(address1);
//
//			Address address2 = new Address();
//			address2.setStreet("70 Grey Street");
//			address2.setCity("Queenstown");
//			address2.setUser(user);
//			user.getAddresses().add(address2);

			Student student = new Student();
			student.setFullName("Asiphe Hashe");
			student.setEmail("ahashe@test.com");
			// student.setSchoolClass(SchoolClass schoolClass);

//			Payslip payslip = new Payslip();
//			payslip.setSalary(25000);
//			payslip.setDeductions(1900);
//			payslip.setAvailableLeaveDays(15);
//			payslip.setEmployee(emp);
//			emp.setPayslip(payslip);

			// Save to database
			// session.persist(user);
			session.persist(student);

			transaction.commit();

			System.out.println("Student saved successfully!");

		} catch (HibernateException e) {
			if (transaction != null)
				transaction.rollback();
			e.printStackTrace();
		} finally {
			session.close();
		}
	}

}

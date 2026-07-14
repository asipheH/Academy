package com.asiphe.persistence;

import java.util.List;

import com.asiphe.model.Student;

public interface StudentRepository {

	void save(Student student);

	void update(Student student);

	void delete(Long id);

	Student findById(Long id);

	List<Student> findAll();

}

package com.asiphe.persistence;

import java.util.List;

import com.asiphe.model.Teacher;

public interface TeacherRepository {

	void save(Teacher teacher);

	void update(Teacher teacher);

	void delete(Long id);

	Teacher findById(Long id);

	List<Teacher> findAll();
}

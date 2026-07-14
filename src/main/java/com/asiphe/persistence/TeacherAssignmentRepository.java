package com.asiphe.persistence;

import java.util.List;

import com.asiphe.model.TeacherAssignment;

public interface TeacherAssignmentRepository {

	void save(TeacherAssignment assignment);

	void delete(Long id);

	List<TeacherAssignment> findAll();
}

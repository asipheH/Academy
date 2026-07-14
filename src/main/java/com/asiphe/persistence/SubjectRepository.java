package com.asiphe.persistence;

import java.util.List;

import com.asiphe.model.Subject;

public interface SubjectRepository {

	void save(Subject subject);

	void update(Subject subject);

	void delete(Long id);

	Subject findById(Long id);

	List<Subject> findAll();
}

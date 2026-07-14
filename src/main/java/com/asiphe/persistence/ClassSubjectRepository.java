package com.asiphe.persistence;

import java.util.List;

import com.asiphe.model.ClassSubject;

public interface ClassSubjectRepository {

	void save(ClassSubject assignment);

	void delete(Long id);

	ClassSubject findById(Long id);

	List<ClassSubject> findAll();
}

package com.asiphe.persistence;

import java.util.List;

import com.asiphe.model.SchoolClass;

public interface ClassRepository {

	void save(SchoolClass schoolClass);

	void update(SchoolClass schoolClass);

	void delete(Long id);

	SchoolClass findById(Long id);

	List<SchoolClass> findAll();
}

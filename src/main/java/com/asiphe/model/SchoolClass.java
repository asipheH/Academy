package com.asiphe.model;

import java.util.List;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;

@Entity
@Table(name = "classes")
public class SchoolClass {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long classId;

	private String className;

	@OneToMany(mappedBy = "schoolClass")
	private List<Student> students;

	@OneToMany(mappedBy = "schoolClass", cascade = CascadeType.ALL)
	private List<ClassSubject> classSubject;

	@OneToMany(mappedBy = "schoolClass")
	private List<TeacherAssignment> teacherAssignment;

	public SchoolClass() {
	}

	public SchoolClass(Long classId, String className, List<Student> students, List<ClassSubject> classSubject,
			List<TeacherAssignment> teacherAssignment) {
		super();
		this.classId = classId;
		this.className = className;
		this.students = students;
		this.classSubject = classSubject;
		this.teacherAssignment = teacherAssignment;
	}

//	public SchoolClass(String className, List<Student> students) {
//		super();
//		this.className = className;
//		this.students = students;
//	}

	public Long getClassId() {
		return classId;
	}

	public void setClassId(Long classId) {
		this.classId = classId;
	}

	public String getClassName() {
		return className;
	}

	public void setClassName(String className) {
		this.className = className;
	}

	public List<ClassSubject> getClassSubject() {
		return classSubject;
	}

	public void setClassSubject(List<ClassSubject> classSubject) {
		this.classSubject = classSubject;
	}

	public List<TeacherAssignment> getTeacherAssignment() {
		return teacherAssignment;
	}

	public void setTeacherAssignment(List<TeacherAssignment> teacherAssignment) {
		this.teacherAssignment = teacherAssignment;
	}

	public List<Student> getStudents() {
		return students;
	}

	public void setStudents(List<Student> students) {
		this.students = students;
	}

//	public List<Student> getStudents() {
//		return students;
//	}
//
//	public void setStudents(List<Student> students) {
//		this.students = students;
//	}

}

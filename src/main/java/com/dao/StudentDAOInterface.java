package com.dao;

import java.util.List;

import com.model.Login;
import com.model.Student;

public interface StudentDAOInterface {

	public String insertStudent(Student s);
	public String selectStudentByUsername(Login l);
	public List<Student> getAllStudents();
	public String deleteStudentByUsername(String username);
	public Student selectUsername(String username);
	public String updateStudent(Student s);
}

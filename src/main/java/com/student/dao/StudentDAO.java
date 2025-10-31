package com.student.dao;

import java.util.ArrayList;

import com.student.dto.Student;

public interface StudentDAO {

	public boolean insertStudent(Student s);//DML
	public boolean updateStudent(Student s);//DML
	public boolean deleteStudent(Student s);//DML
	public Student getStudent(String mail,String password);//DQL
	public Student  getStudent(long phone,String mail);
	public ArrayList<Student> getStudent();
	public Student getStudent(String name);
	

}

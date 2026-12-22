package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Login;
import com.model.Student;
import com.utility.DBConnection;

public class StudentDAO implements StudentDAOInterface {

	Connection con = null;
	String status = "fail";

	public String insertStudent(Student s) {
		try {
			con = DBConnection.getConnection();

			PreparedStatement ps = con.prepareStatement("insert into students values(?,?,?,?)");
			ps.setString(1, s.getUsername());
			ps.setString(2, s.getFirstname());
			ps.setString(3, s.getLastname());
			ps.setString(4, s.getPassword());

			int n = ps.executeUpdate();
			if (n > 0) {
				status = "success";
			}
		} catch (Exception e) {
			System.out.println(e);
		}

		return status;

	}

	public String selectStudentByUsername(Login l) {
		try {
			con = DBConnection.getConnection();

			PreparedStatement ps = con.prepareStatement("select * from students where username=? and password=?");
			ps.setString(1, l.getUsername());
			ps.setString(2, l.getPassword());

			int count = 0;
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				count++;
			}
			if(count>0) {
				status = "success";
			}
		} catch (Exception e) {
			System.out.println(e);
		}

		return status;
	}
	
	public List<Student> getAllStudents(){
		List<Student> list = new ArrayList<Student>();
		try {
			con = DBConnection.getConnection();

			PreparedStatement ps = con.prepareStatement("select * from students");

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Student s = new Student();
				s.setUsername(rs.getString(1));
				s.setFirstname(rs.getString(2));
				s.setLastname(rs.getString(3));
				s.setPassword(rs.getString(4));
				list.add(s);
			}
		} catch (Exception e) {
			System.out.println(e);
		}
		return list;
	}
	
	public String deleteStudentByUsername(String username) {
		try {
			con = DBConnection.getConnection();

			PreparedStatement ps = con.prepareStatement("delete from student where username=?");
			ps.setString(1, username);

			int n = ps.executeUpdate();
			if (n > 0) {
				status = "success";
			}
		} catch (Exception e) {
			System.out.println(e);
		}

		return status;
	}
	
	public Student selectUsername(String username) {
		Student s = new Student();
		try {
			con = DBConnection.getConnection();

			PreparedStatement ps = con.prepareStatement("select * from students where username=?");
			ps.setString(1, username);

			int count = 0;
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				s.setUsername(rs.getString(1));
				s.setFirstname(rs.getString(2));
				s.setLastname(rs.getString(3));
				s.setPassword(rs.getString(4));
			}
			if(count>0) {
				status = "success";
			}
		} catch (Exception e) {
			System.out.println(e);
		}

		return s;
	}
	
	public String updateStudent(Student s) {
		try {
			con = DBConnection.getConnection();

			PreparedStatement ps = con.prepareStatement("update student set firstname=?, lastname=?, password=? where username=?");
			ps.setString(1, s.getFirstname());
			ps.setString(2, s.getLastname());
			ps.setString(3, s.getPassword());
			ps.setString(4, s.getUsername());

			int n = ps.executeUpdate();
			if (n > 0) {
				status = "success";
			}
		} catch (Exception e) {
			System.out.println(e);
		}

		return status;
	}
}

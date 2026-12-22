package com.model;

public class Login {

	private String username;
	private String password;
	
	public Login() {
		
	}
	
	public Login(String u, String p) {
		this.username=u;
		this.password=p;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
	
	public String toString() {
		return username;
	}
}

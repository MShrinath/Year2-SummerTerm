package com.klu;

import java.io.Serializable;
import java.util.List;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

@Entity
@Table(name="teacher")
public class Teacher implements Serializable {

	private static final long serialVersionUID = 1L;
	
	@Id
	int t_id;
	@Column(name="t_name")
	String t_name;
	
	@OneToMany(mappedBy = "t_id")
	List<Student> students;
	
	
	public String getT_name() {
		return t_name;
	}
	public void setT_name(String t_name) {
		this.t_name = t_name;
	}
	public int getT_id() {
		return t_id;
	}
	public void setT_id(int t_id) {
		this.t_id = t_id;
	}

	public String toString() {
		return "ID: " + t_id + ", NAME: " + t_name;
	}
}

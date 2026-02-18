package com.klu;

import java.io.Serializable;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Persistence;
import javax.persistence.Table;


@Entity
@Table(name="stu_table")
public class Student implements Serializable {

	private static final long serialVersionUID = 1L;
	
	@Id
	int id;
	@Column(name="stu_name")
	String name;
	double cgpa;
	
	@ManyToOne
	@JoinColumn(name="t_id")
	Teacher t_id;
	

	public int getId() {
		return id;
	}	

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public double getCgpa() {
		return cgpa;
	}

	public void setCgpa(double cgpa) {
		this.cgpa = cgpa;
	}

	public Teacher getT_id() {
		return t_id;
	}

	public void setT_id(int t_id) {
	    EntityManagerFactory emf = Persistence.createEntityManagerFactory("jpa");
	    EntityManager em = emf.createEntityManager();
	    Teacher teacher = em.find(Teacher.class, t_id);
	    em.close();
	    emf.close();
	    this.t_id = teacher;
	  }

	public String toString() {
		return "ID: " + id + ", NAME: " + name + ", CGPA: " + cgpa+", TEACHER: "+t_id;
	}

}

package com.klu;

import java.util.List;

import javax.ejb.TransactionManagement;
import javax.ejb.TransactionManagementType;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.RequestScoped;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.persistence.Query;
import javax.validation.constraints.NotNull;

@ManagedBean(name="t", eager=true)
@RequestScoped
@TransactionManagement(value=TransactionManagementType.BEAN)
public class TeacherService {
	@NotNull(message="It should not be null")
	int t_id;
	String t_name;
	List<Teacher> l ;
	
	public int getT_id() {
		return t_id;
	}
	public void setT_id(int t_id) {
		this.t_id = t_id;
	}
	public String getT_name() {
		return t_name;
	}
	public void setT_name(String t_name) {
		this.t_name = t_name;
	}
	
	public List<Teacher> getL() {
		return l;
	}
	public void setL(List<Teacher> l) {
		this.l = l;
	}


	Teacher t1 = new Teacher();
	
	public void insert() {
		t1.setT_id(t_id);
		t1.setT_name(t_name);
		try {
			EntityManagerFactory emf = Persistence.createEntityManagerFactory("jpa");
			EntityManager em = emf.createEntityManager();
			em.getTransaction().begin();
			em.persist(t1);
			em.getTransaction().commit();
			em.close();
			emf.close();
			System.out.println("Teacher Inserted Successfully");
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public void update() {
		t1.setT_id(t_id);
		t1.setT_name(t_name);
		try {
			EntityManagerFactory emf = Persistence.createEntityManagerFactory("jpa");
			EntityManager em = emf.createEntityManager();
			em.getTransaction().begin();
			em.merge(t1);
			em.getTransaction().commit();
			em.close();
			emf.close();
			System.out.println("Teacher Updated Successfully");
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	public void remove() {
		try {
			EntityManagerFactory emf = Persistence.createEntityManagerFactory("jpa");
			EntityManager em = emf.createEntityManager();
			Teacher t2 = em.find(Teacher.class, t_id);
			em.getTransaction().begin();
			em.remove(t2);
			em.getTransaction().commit();
			em.close();
			emf.close();
			System.out.println("Teacher Removed Successfully");
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	  @SuppressWarnings("unchecked")
	  public void findAll() {
	    try {
	      EntityManagerFactory emf = Persistence.createEntityManagerFactory("jpa");
	      EntityManager em = emf.createEntityManager();
	      
	      Query qry = em.createQuery("select T from Teacher T");
	      l=qry.getResultList();
	      
	      em.close();
	      emf.close();
	      System.out.println("Teacher Data Reterieved");
	      System.out.println(l);
	    }catch (Exception e) {
	      e.printStackTrace();
	    }
	  }
	
}

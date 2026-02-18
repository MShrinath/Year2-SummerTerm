package com.klu;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.List;

import javax.ejb.TransactionManagement;
import javax.ejb.TransactionManagementType;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.RequestScoped;
import javax.inject.Inject;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.persistence.Query;
import javax.validation.constraints.NotNull;

@ManagedBean(name="s", eager=true)
@RequestScoped
@TransactionManagement(value=TransactionManagementType.BEAN)
public class StudentService {

	@NotNull(message="It should not be null")
	int id;
	String name;
	double gcpa;
	int t_id;
	
	List<Student> l ;
	
	String restapi_result;
	String jms_result;
	
	@Inject
	JMSService jms;
	
	String msg;
	
	
	
	public String getJms_result() {
		return jms_result;
	}
	public void setJms_result(String jms_result) {
		this.jms_result = jms_result;
	}
	public String getRestapi_result() {
		return restapi_result;
	}
	public void setRestapi_result(String restapi_result) {
		this.restapi_result = restapi_result;
	}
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
	public double getGcpa() {
		return gcpa;
	}
	public void setGcpa(double gcpa) {
		this.gcpa = gcpa;
	}
	public List<Student> getL() {
		return l;
	}
	public void setL(List<Student> l) {
		this.l = l;
	}
	public int getT_id() {
		return t_id;
	}
	public void setT_id(int t_id) {
		this.t_id = t_id;
	}
	public String getMsg() {
		return msg;
	}
	public void setMsg(String msg) {
		this.msg = msg;
	}




	Student s1 = new Student();
	
	                                                    
	public void insert() {
		s1.setCgpa(gcpa);
		s1.setId(id);
		s1.setName(name);
		s1.setT_id(t_id);
		try {
			EntityManagerFactory emf = Persistence.createEntityManagerFactory("jpa");
			EntityManager em = emf.createEntityManager();
			em.getTransaction().begin();
			em.persist(s1);
			em.getTransaction().commit();
			em.close();
			emf.close();
			System.out.println("Student Inserted Successfully");
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	public void update() {
		s1.setCgpa(gcpa);
		s1.setId(id);
		s1.setName(name);
		s1.setT_id(t_id);
		try {
			EntityManagerFactory emf = Persistence.createEntityManagerFactory("jpa");
			EntityManager em = emf.createEntityManager();
			em.getTransaction().begin();
			em.merge(s1);
			em.getTransaction().commit();
			em.close();
			emf.close();
			System.out.println("Student Updated Successfully");
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	public void remove() {
		try {
			EntityManagerFactory emf = Persistence.createEntityManagerFactory("jpa");
			EntityManager em = emf.createEntityManager();
			Student s2 = em.find(Student.class, id);
			em.getTransaction().begin();
			em.remove(s2);
			em.getTransaction().commit();
			em.close();
			emf.close();
			System.out.println("Student Removed Successfully");
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	  @SuppressWarnings("unchecked")
	  public void findAll() {
	    try {
	      EntityManagerFactory emf = Persistence.createEntityManagerFactory("jpa");
	      EntityManager em = emf.createEntityManager();
	      
	      Query qry = em.createQuery("select S from Student S");
	      l=qry.getResultList();
	      
	      em.close();
	      emf.close();
	      System.out.println("Student Data Reterieved");
	      System.out.println(l);
	    }catch (Exception e) {
	      e.printStackTrace();
	    }
	  }

	public void callDelete() throws IOException{
		URL url = new URL("http://localhost:8080/jsfdb/rest/call/5");
		HttpURLConnection con = (HttpURLConnection) url.openConnection();
		con.setRequestMethod("DELETE");
		con.setRequestProperty("Application","application/json") ;
		BufferedReader  br  = new BufferedReader(new InputStreamReader(con.getInputStream()));
		restapi_result = br.readLine();
		System.out.println(restapi_result);
	}
	public void callPut() throws IOException{
		URL url = new URL("http://localhost:8080/jsfdb/rest/call?a=12&b=23");
		HttpURLConnection con = (HttpURLConnection) url.openConnection();
		con.setRequestMethod("PUT");
		con.setRequestProperty("Application","application/json") ;
		BufferedReader  br  = new BufferedReader(new InputStreamReader(con.getInputStream()));
		restapi_result = br.readLine();
		System.out.println(restapi_result);
	}
	
	public void sender() {
		  jms.sendMsg(msg);
		  System.out.println("Message Sent");
	}
	public void reciever() {
		jms_result = jms.receiveMsg();
		  System.out.println(jms_result);
	}
	
	
}

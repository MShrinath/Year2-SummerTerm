package com.klu;

import javax.ejb.EJB;
import javax.persistence.Transient;
import javax.faces.bean.ManagedBean;

@ManagedBean(name = "b1", eager = true)
public class CaclService {

	int n1,n2,res;
	@EJB
	@Transient
	Calc b;
	public int getN1() {
		return n1;
	}
	public void setN1(int n1) {
		this.n1 = n1;
	}
	public int getN2() {
		return n2;
	}
	public void setN2(int n2) {
		this.n2 = n2;
	}
	public int getRes() {
		return res;
	}
	public void setRes(int res) {
		this.res = res;
	}

	public void add() {
		res=n1+n2;
	}
	public void sub() {
		res=n1-n2;
	}

}
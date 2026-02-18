package com.klu;

import javax.annotation.security.RolesAllowed;
import javax.ejb.Stateless;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.validation.constraints.Digits;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Past;
import javax.validation.constraints.Pattern;
import javax.ws.rs.ApplicationPath;

import org.jboss.security.identity.Role;

@Stateless
public class Calc {

	int n1,n2,res;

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

}

@OneToMany(mappedBy = "payable")


@Pattern(regexp = "fucku")

@Past(message = "jj")


@Digits(integer = 3,fraction = 2)

@NamedQuery(name = ".............", query = "select c from Claim c left outer join fetch c.item where c.cliamnt=:param")

@RolesAllowed(Role.manager_role)
@RolesAllowed(Role.employee_role)
@RolesAllowed(Role.admin_role)

@ApplicationPath("/rest")


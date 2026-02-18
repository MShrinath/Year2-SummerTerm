package com.klu;

import javax.ws.rs.ApplicationPath;
import javax.ws.rs.Consumes;
import javax.ws.rs.DELETE;
import javax.ws.rs.FormParam;
import javax.ws.rs.GET;
import javax.ws.rs.POST;
import javax.ws.rs.PUT;
import javax.ws.rs.Path;
import javax.ws.rs.PathParam;
import javax.ws.rs.Produces;
import javax.ws.rs.QueryParam;
import javax.ws.rs.core.Application;
import javax.ws.rs.core.MediaType;

@ApplicationPath("/rest")
@Path("/")
public class RestService extends Application{
	
	@GET
	@Path("/call")
	@Produces(MediaType.APPLICATION_JSON)
//	@Produces(MediaType.APPLICATION_XML)
//	@Produces(MediaType.TEXT_PLAIN)
	public String fun1() {
		return "This is function fun1";
	}

	
	@GET
	@Path("/call/{a}/{b}")
	public String fun2(@PathParam("a") int a,@PathParam("b") int b){
		return "fun2    a+b val = "+(a+b);
		
	}
	
	@POST
	@Path("/call")
	@Consumes(MediaType.APPLICATION_FORM_URLENCODED)
	public String fun3(@FormParam("a") int a,@FormParam("b") int b){
		return "fun3    a+b val = "+(a+b);
		
	}
	@DELETE
	@Path("/call/{id}")
	public String fun4(@PathParam("id") int id){
		return "fun4    "  +id +"  deleted";
	}

	@GET
	@Path("/trigger")
	public String fun5(@QueryParam("a") int a,@QueryParam("b") int b){
		return "fun5    a+b val = "+(a+b);	
	}
	
	@PUT
	@Path("/call")
	public String fun6(@QueryParam("a") int a,@QueryParam("b") int b){
		return "fu6    a+b val = "+(a+b);
	}
}

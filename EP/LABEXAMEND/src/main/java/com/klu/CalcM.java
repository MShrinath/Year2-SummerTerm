package com.klu;
import javax.ejb.EJB;
import javax.faces.bean.ManagedBean;
import javax.persistence.Transient;
@ManagedBean(name = "b1", eager = true)
public class  CalcM {


    private int number1;
    private int number2;
    private String operation;
    private int result;

    @EJB
    @Transient
    Calc c;
    // Getters and setters for number1, number2, operation, and result
    public int getNumber1() {
        return number1;
    }

    public void setNumber1(int number1) {
        this.number1 = number1;
    }

    public int getNumber2() {
        return number2;
    }

    public void setNumber2(int number2) {
        this.number2 = number2;
    }

    public String getOperation() {
        return operation;
    }

    public void setOperation(String operation) {
        this.operation = operation;
    }

    public int getResult() {
        return result;
    }

    public void setResult(int result) {
        this.result = result;
    }
    
    public int add(int num1, int num2) {
        return num1 + num2;
    }

    public int subtract(int num1, int num2) {
        return num1 - num2;
    }

    // Method to perform calculation
    public void calculate() {
        switch (operation) {
            case "add":
                result = add(number1, number2);
                break;
            case "sub":
                result = subtract(number1, number2);
                break;
        }
    }
}

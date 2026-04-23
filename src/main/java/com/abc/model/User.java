package com.abc.model;
import java.sql.Timestamp;

public class User {
    private int userId; private String username; private String password;
    private String fullName; private String email; private String cellphone;
    private String address; private String role; private Timestamp createdAt;

    public User() {}
    public User(String username,String password,String fullName,
                String email,String cellphone,String address) {
        this.username=username; this.password=password; this.fullName=fullName;
        this.email=email; this.cellphone=cellphone; this.address=address; this.role="customer";
    }
    public int       getUserId()   { return userId; }
    public void      setUserId(int v)      { userId=v; }
    public String    getUsername() { return username; }
    public void      setUsername(String v) { username=v; }
    public String    getPassword() { return password; }
    public void      setPassword(String v) { password=v; }
    public String    getFullName() { return fullName; }
    public void      setFullName(String v) { fullName=v; }
    public String    getEmail()    { return email; }
    public void      setEmail(String v)    { email=v; }
    public String    getCellphone(){ return cellphone; }
    public void      setCellphone(String v){ cellphone=v; }
    public String    getAddress()  { return address; }
    public void      setAddress(String v)  { address=v; }
    public String    getRole()     { return role; }
    public void      setRole(String v)     { role=v; }
    public Timestamp getCreatedAt(){ return createdAt; }
    public void      setCreatedAt(Timestamp v){ createdAt=v; }
}

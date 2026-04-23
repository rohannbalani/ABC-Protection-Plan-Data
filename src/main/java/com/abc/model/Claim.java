package com.abc.model;
import java.sql.Date;
import java.sql.Timestamp;

public class Claim {
    private int claimId; private int regId;
    private Date dateOfClaim; private String description;
    private String status; private Timestamp submittedAt; private Timestamp updatedAt;
    private String username; private String productName; private String serialNo;

    public int       getClaimId()     { return claimId; }
    public void      setClaimId(int v)         { claimId=v; }
    public int       getRegId()       { return regId; }
    public void      setRegId(int v)           { regId=v; }
    public Date      getDateOfClaim() { return dateOfClaim; }
    public void      setDateOfClaim(Date v)    { dateOfClaim=v; }
    public String    getDescription() { return description; }
    public void      setDescription(String v)  { description=v; }
    public String    getStatus()      { return status; }
    public void      setStatus(String v)       { status=v; }
    public Timestamp getSubmittedAt() { return submittedAt; }
    public void      setSubmittedAt(Timestamp v){ submittedAt=v; }
    public Timestamp getUpdatedAt()   { return updatedAt; }
    public void      setUpdatedAt(Timestamp v) { updatedAt=v; }
    public String    getUsername()    { return username; }
    public void      setUsername(String v)     { username=v; }
    public String    getProductName() { return productName; }
    public void      setProductName(String v)  { productName=v; }
    public String    getSerialNo()    { return serialNo; }
    public void      setSerialNo(String v)     { serialNo=v; }
}

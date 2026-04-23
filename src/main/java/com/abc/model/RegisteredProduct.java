package com.abc.model;
import java.sql.Date;
import java.sql.Timestamp;

public class RegisteredProduct {
    private int regId; private int userId; private int catalogId;
    private String productName; private String serialNo;
    private Date purchaseDate; private Timestamp registeredAt;

    public int       getRegId()        { return regId; }
    public void      setRegId(int v)           { regId=v; }
    public int       getUserId()       { return userId; }
    public void      setUserId(int v)          { userId=v; }
    public int       getCatalogId()    { return catalogId; }
    public void      setCatalogId(int v)       { catalogId=v; }
    public String    getProductName()  { return productName; }
    public void      setProductName(String v)  { productName=v; }
    public String    getSerialNo()     { return serialNo; }
    public void      setSerialNo(String v)     { serialNo=v; }
    public Date      getPurchaseDate() { return purchaseDate; }
    public void      setPurchaseDate(Date v)   { purchaseDate=v; }
    public Timestamp getRegisteredAt() { return registeredAt; }
    public void      setRegisteredAt(Timestamp v){ registeredAt=v; }
}

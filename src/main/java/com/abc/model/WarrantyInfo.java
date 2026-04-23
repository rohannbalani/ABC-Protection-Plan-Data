package com.abc.model;
import java.sql.Date;

/** DTO for the Warranty Status page (Phase 3 - New Feature). */
public class WarrantyInfo {
    private String productName; private String serialNo;
    private Date purchaseDate; private Date expiryDate;
    private long daysRemaining; private int percentUsed; private int claimCount;

    public String getProductName()   { return productName; }
    public void   setProductName(String v)  { productName=v; }
    public String getSerialNo()      { return serialNo; }
    public void   setSerialNo(String v)     { serialNo=v; }
    public Date   getPurchaseDate()  { return purchaseDate; }
    public void   setPurchaseDate(Date v)   { purchaseDate=v; }
    public Date   getExpiryDate()    { return expiryDate; }
    public void   setExpiryDate(Date v)     { expiryDate=v; }
    public long   getDaysRemaining() { return daysRemaining; }
    public void   setDaysRemaining(long v)  { daysRemaining=v; }
    public int    getPercentUsed()   { return percentUsed; }
    public void   setPercentUsed(int v)     { percentUsed=v; }
    public int    getClaimCount()    { return claimCount; }
    public void   setClaimCount(int v)      { claimCount=v; }
}

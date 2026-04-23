package com.abc.model;

public class ProductCatalog {
    private int catalogId; private String productName; private String model;
    private String category; private String description;

    public int    getCatalogId()   { return catalogId; }
    public void   setCatalogId(int v)      { catalogId=v; }
    public String getProductName() { return productName; }
    public void   setProductName(String v) { productName=v; }
    public String getModel()       { return model; }
    public void   setModel(String v)       { model=v; }
    public String getCategory()    { return category; }
    public void   setCategory(String v)    { category=v; }
    public String getDescription() { return description; }
    public void   setDescription(String v) { description=v; }
}

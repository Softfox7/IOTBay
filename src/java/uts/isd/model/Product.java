/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package uts.isd.model;

/**
 *
 * @author himso
 */
public class Product {
 private int    product_ID;
 private String product_name;
 private String product_type;
 private Double product_price;
 private int   product_quantity;

    public Product(int product_ID, String product_name, String product_type, Double product_price, int product_quantity) {
        this.product_ID = product_ID;
        this.product_name = product_name;
        this.product_type = product_type;
        this.product_price = product_price;
        this.product_quantity = product_quantity;
    }

    public int getProduct_ID() {
        return product_ID;
    }

    public void setProduct_ID(int product_ID) {
        this.product_ID = product_ID;
    }

    public String getProduct_name() {
        return product_name;
    }

    public void setProduct_name(String product_name) {
        this.product_name = product_name;
    }

    public String getProduct_type() {
        return product_type;
    }

    public void setProduct_type(String product_type) {
        this.product_type = product_type;
    }

    public Double getProduct_price() {
        return product_price;
    }

    public void setProduct_price(Double product_price) {
        this.product_price = product_price;
    }

    public int getProduct_quantity() {
        return product_quantity;
    }

    public void setProduct_quanity(int product_quanity) {
        this.product_quantity = product_quanity;
    }
 

 
 
 
}

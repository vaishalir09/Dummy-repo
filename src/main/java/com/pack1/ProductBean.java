package com.pack1;

import java.io.Serializable;

public class ProductBean implements Serializable {
  private String p_code,p_name,p_pcompany, p_price, p_qty;

  public String getP_code() {
	return p_code;
  }

  public void setP_code(String p_code) {
	this.p_code = p_code;
  }

  public String getP_name() {
	return p_name;
  }

  public void setP_name(String p_name) {
	this.p_name = p_name;
  }

  public String getP_pcompany() {
	return p_pcompany;
  }

  public void setP_pcompany(String p_pcompany) {
	this.p_pcompany = p_pcompany;
  }

  public String getP_price() {
	return p_price;
  }

  public void setP_price(String p_price) {
	this.p_price = p_price;
  }

  public String getP_qty() {
	return p_qty;
  }

  public void setP_qty(String p_qty) {
	this.p_qty = p_qty;
  }
  public ProductBean() {}
}

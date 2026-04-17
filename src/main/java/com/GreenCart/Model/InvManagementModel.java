package com.GreenCart.Model;

public class InvManagementModel {

	private int pid;
	private String prodName;
	private double price;
	private int fid;
	private double quantityAdded;
	private String dateAdded;
	private int categoryId;
	private String categoryName;

	public InvManagementModel() {

	}

	public InvManagementModel(int pid, String prodName, double price, int fid, double quantityAdded, String dateAdded,
			int categoryId, String categoryName) {
		this.pid = pid;
		this.prodName = prodName;
		this.price = price;
		this.fid = fid;
		this.quantityAdded = quantityAdded;
		this.dateAdded = dateAdded;
		this.categoryId = categoryId;
		this.categoryName = categoryName;
	}

	public int getPid() {
		return pid;
	}

	public void setPid(int pid) {
		this.pid = pid;
	}

	public String getProdName() {
		return prodName;
	}

	public void setProdName(String prodName) {
		this.prodName = prodName;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public int getFid() {
		return fid;
	}

	public void setFid(int fid) {
		this.fid = fid;
	}

	public double getQuantityAdded() {
		return quantityAdded;
	}

	public void setQuantityAdded(double quantityAdded) {
		this.quantityAdded = quantityAdded;
	}

	public String getDateAdded() {
		return dateAdded;
	}

	public void setDateAdded(String dateAdded) {
		this.dateAdded = dateAdded;
	}

	public int getCategoryId() {
		return categoryId;
	}

	public void setCategoryId(int categoryId) {
		this.categoryId = categoryId;
	}

	public String getCategoryName() {
		return categoryName;
	}

	public void setCategoryName(String categoryName) {
		this.categoryName = categoryName;
	}

	@Override
	public String toString() {
		return "pid=" + pid + ", prodName=" + prodName + ", price=" + price + ", fid=" + fid + ", quantityAdded="
				+ quantityAdded + ", dateAdded=" + dateAdded + ", categoryId=" + categoryId + ", categoryName=" + categoryName;
	}

}

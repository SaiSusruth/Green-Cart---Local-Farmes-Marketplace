package com.GreenCart.Model;

public class ProductModel {
	
	private int productId;
	private int farmerId;
	private String productName;
	private int quantity;
	private double price;
	private String category;
	private String description;
	private String createdDate;
	private String farmerName;
	
	public ProductModel() {
	}
	
	public ProductModel(int farmerId, String productName, int quantity, double price, String category, String description) {
		this.farmerId = farmerId;
		this.productName = productName;
		this.quantity = quantity;
		this.price = price;
		this.category = category;
		this.description = description;
	}
	
	public int getProductId() {
		return productId;
	}
	
	public void setProductId(int productId) {
		this.productId = productId;
	}
	
	public int getFarmerId() {
		return farmerId;
	}
	
	public void setFarmerId(int farmerId) {
		this.farmerId = farmerId;
	}
	
	public String getProductName() {
		return productName;
	}
	
	public void setProductName(String productName) {
		this.productName = productName;
	}
	
	public int getQuantity() {
		return quantity;
	}
	
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	
	public double getPrice() {
		return price;
	}
	
	public void setPrice(double price) {
		this.price = price;
	}
	
	public String getCategory() {
		return category;
	}
	
	public void setCategory(String category) {
		this.category = category;
	}
	
	public String getDescription() {
		return description;
	}
	
	public void setDescription(String description) {
		this.description = description;
	}
	
	public String getCreatedDate() {
		return createdDate;
	}
	
	public void setCreatedDate(String createdDate) {
		this.createdDate = createdDate;
	}
	
	public String getFarmerName() {
		return farmerName;
	}
	
	public void setFarmerName(String farmerName) {
		this.farmerName = farmerName;
	}
} 
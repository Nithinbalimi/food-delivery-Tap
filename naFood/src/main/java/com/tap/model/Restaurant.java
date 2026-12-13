package com.tap.model;

public class Restaurant {
	private int restaruntId;
	private String name;
	private String cuisineType;
	private int deliveryTime;
	private String address;
	private int rating;
	private boolean isActive;
	private String imagePath;
	
	public Restaurant() {
		// TODO Auto-generated constructor stub
	}
	
	public Restaurant(int restaruntId, String name, String cuisineType, int deliveryTime, String address, int rating,
			boolean isActive, String imagePath) {
		super();
		this.restaruntId = restaruntId;
		this.name = name;
		this.cuisineType = cuisineType;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.isActive = isActive;
		this.imagePath = imagePath;
	}

	public Restaurant(String name, String cuisineType, int deliveryTime, String address, int rating, boolean isActive,
			String imagePath) {
		super();
		this.name = name;
		this.cuisineType = cuisineType;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.isActive = isActive;
		this.imagePath = imagePath;
	}
	
	
	public Restaurant(String name, String cuisineType, int deliveryTime, String address, int rating, boolean isActive) {
		super();
		this.name = name;
		this.cuisineType = cuisineType;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.isActive = isActive;
	}

	public int getRestaruntId() {
		return restaruntId;
	}

	public void setRestaruntId(int restaruntId) {
		this.restaruntId = restaruntId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getCuisineType() {
		return cuisineType;
	}

	public void setCuisineType(String cuisineType) {
		this.cuisineType = cuisineType;
	}

	public int getDeliveryTime() {
		return deliveryTime;
	}

	public void setDeliveryTime(int deliveryTime) {
		this.deliveryTime = deliveryTime;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public int getRating() {
		return rating;
	}

	public void setRating(int rating) {
		this.rating = rating;
	}

	public boolean isActive() {
		return isActive;
	}

	public void setActive(boolean isActive) {
		this.isActive = isActive;
	}

	public String getImagePath() {
		return imagePath;
	}

	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}

	@Override
	public String toString() {
		return "Restaurant [restaruntId=" + restaruntId + ", name=" + name + ", cuisineType=" + cuisineType
				+ ", deliveryTime=" + deliveryTime + ", address=" + address + ", rating=" + rating + ", isActive="
				+ isActive + ", imagePath=" + imagePath + "]";
	}

	
	
	
	
}

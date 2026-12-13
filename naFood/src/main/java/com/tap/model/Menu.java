package com.tap.model;

public class Menu {
	
	private int menuId;
	private String itemName;
	private String description;
	private double price;
	private boolean isAvailable;
	private String imagePath;
	private int menu_Restaurant_Id;
	
	public Menu() {
		// TODO Auto-generated constructor stub
	}

	public Menu(int menuId, String itemName, String description, double price, boolean isAvailable, String imagePath,
			int menu_Restaurant_Id) {
		super();
		this.menuId = menuId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.imagePath = imagePath;
		this.menu_Restaurant_Id = menu_Restaurant_Id;
	}
	
	

	public Menu(String itemName, String description, double price, boolean isAvailable, String imagePath,
			int menu_Restaurant_Id) {
		super();
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.imagePath = imagePath;
		this.menu_Restaurant_Id = menu_Restaurant_Id;
	}

	public Menu(String itemName, String description, double price, boolean isAvailable, String imagePath) {
		super();
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.imagePath = imagePath;
		
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public String getItemName() {
		return itemName;
	}

	public void setItemName(String itemName) {
		this.itemName = itemName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public boolean isAvailable() {
		return isAvailable;
	}

	public void setAvailable(boolean isAvailable) {
		this.isAvailable = isAvailable;
	}

	public String getImagePath() {
		return imagePath;
	}

	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}

	public int getMenu_Restaurant_Id() {
		return menu_Restaurant_Id;
	}

	public void setMenu_Restaurant_Id(int menu_Restaurant_Id) {
		this.menu_Restaurant_Id = menu_Restaurant_Id;
	}

	@Override
	public String toString() {
		return "Menu [menuId=" + menuId + ", itemName=" + itemName + ", description=" + description + ", price=" + price
				+ ", isAvailable=" + isAvailable + ", imagePath=" + imagePath + ", menu_Restaurant_Id="
				+ menu_Restaurant_Id + "]";
	}


	
	
	
}

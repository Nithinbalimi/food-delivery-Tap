package com.tap.model;

public class OrderItem {
	
	private int orderItemId;
	private int quantity;
	private double itemTotal;
	private int orderId;
	private int menuId;
	
	public OrderItem() {
		// TODO Auto-generated constructor stub
	}

	public OrderItem(int orderItemId, int quantity, double itemTotal, int orderId, int menuId) {
		super();
		this.orderItemId = orderItemId;
		this.quantity = quantity;
		this.itemTotal = itemTotal;
		this.orderId = orderId;
		this.menuId = menuId;
	}

	public OrderItem(int quantity, double itemTotal, int orderId, int menuId) {
		super();
		this.quantity = quantity;
		this.itemTotal = itemTotal;
		this.orderId = orderId;
		this.menuId = menuId;
	}

	public int getOrderItemId() {
		return orderItemId;
	}

	public void setOrderItemId(int orderItemId) {
		this.orderItemId = orderItemId;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getItemTotal() {
		return itemTotal;
	}

	public void setItemTotal(double itemTotal) {
		this.itemTotal = itemTotal;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	@Override
	public String toString() {
		return "OrderItem [orderItemId=" + orderItemId + ", quantity=" + quantity + ", itemTotal=" + itemTotal
				+ ", orderId=" + orderId + ", menuId=" + menuId + "]";
	}

	
	

	
}

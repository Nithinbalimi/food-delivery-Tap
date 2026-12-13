package com.tap.model;

import java.util.HashMap;

public class Cart {
	HashMap<Integer,CartItem> item;

	public Cart() 
	{
		item=new HashMap<Integer, CartItem>();
	}
	
	public HashMap<Integer, CartItem> getItem() 
	{
		return item;
	}

	public void setItem(HashMap<Integer, CartItem> item) 
	{
		this.item = item;
	}

	public void add(CartItem cartItem) {
		if(item.containsKey(cartItem.getMenuId())) {
			
			CartItem existingitem = item.get(cartItem.getMenuId());
			existingitem.setQuantity(existingitem.getQuantity()+1);
			
			
		}else {
			item.put(cartItem.getMenuId(),cartItem);
		}
		
	}

	public void updateItem(int menuId, int quantity) {
		
		 CartItem existingItem = item.get(menuId);

		    if (existingItem != null) {

		        int updatedQuantity = existingItem.getQuantity() + quantity;

		        // Keep at least one item in the cart.
		        if (updatedQuantity >= 1) {
		            existingItem.setQuantity(updatedQuantity);
		        }else {
		        	item.remove(menuId);
		        }
		    }	
	}

	public void deleteItem(int menuId) {
		// TODO Auto-generated method stub
		item.remove(menuId);
		
	}

	
	
	
	
}

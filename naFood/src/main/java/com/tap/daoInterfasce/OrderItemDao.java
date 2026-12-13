package com.tap.daoInterfasce;

import java.util.List;

import com.tap.model.OrderItem;

public interface OrderItemDao {

	void addOrderItem(OrderItem orderItem);
	OrderItem getOrderItem(int id);
	void updateOrderItem(OrderItem orderItem);
	void deleteOrderItem(int id);
	List<OrderItem> getAllOrderItem();
	List<OrderItem> getOrderItemsByOrderId(int orderId);
}

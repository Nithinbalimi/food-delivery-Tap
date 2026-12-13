package com.tap.daoInterfasce;

import java.util.List;

import com.tap.model.OrderTable;


public interface OrderTableDao {

	int addOrderTable(OrderTable orderTable);
	OrderTable getOrderTable(int orderId);
	void updateOrderTable(OrderTable orderTable);
	void deleteOrderTable(int orderId);
	List<OrderTable> getAllOrderTable();
	List<OrderTable> getOrdersByUserId(int userId);
}

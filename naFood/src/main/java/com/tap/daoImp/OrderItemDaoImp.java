package com.tap.daoImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.daoInterfasce.OrderItemDao;
import com.tap.model.OrderItem;
import com.tap.utility.DbConnection;

public class OrderItemDaoImp implements OrderItemDao {

	Connection con=null;
	
	@Override
	public void addOrderItem(OrderItem orderItem) {
		String INSERT_QUERY="insert into orderItem (quantity,ItemTotal,OrderId,MenuId) values(?,?,?,?)";
		con=DbConnection.getConnection();
		try {
			PreparedStatement pstmt=con.prepareStatement(INSERT_QUERY);
			pstmt.setInt(1, orderItem.getQuantity());
			pstmt.setDouble(2, orderItem.getItemTotal());
			pstmt.setInt(3, orderItem.getOrderId());
			pstmt.setInt(4, orderItem.getMenuId());
			
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public OrderItem getOrderItem(int id) {
		String SELECT_QUERY="select * from OrderItem where OrderItemId=?";
		con=DbConnection.getConnection();
		ResultSet res;
		OrderItem oi = null;
		try {
			PreparedStatement pstmt=con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1, id);
			res=pstmt.executeQuery();
			while(res.next()) {
				oi=getOrderItemFromResultset(res);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return oi;
	}

	private OrderItem getOrderItemFromResultset(ResultSet res) throws SQLException {
		int id=res.getInt("orderItemId");
		int quantity=res.getInt("Quantity");
		double itemTotam=res.getDouble("ItemTotal");
		int orderId=res.getInt("OrderId");
		int menuId=res.getInt("menuId");
		OrderItem oi=new OrderItem(id, quantity, itemTotam, orderId, menuId);
		return oi;
	}

	@Override
	public void updateOrderItem(OrderItem orderItem) {
		String UPDATE_QUERY="Update OrderItem set Quantity=?,ItemTotal=?,OrderId=?,MenuId=? where OrderItemId=?";
		con=DbConnection.getConnection();
		try {
			PreparedStatement pstmt=con.prepareStatement(UPDATE_QUERY);
			pstmt.setInt(1, orderItem.getQuantity());
			pstmt.setDouble(2, orderItem.getItemTotal());
			pstmt.setInt(3, orderItem.getOrderId());
			pstmt.setInt(4, orderItem.getMenuId());
			
			pstmt.setInt(5, orderItem.getOrderItemId());
			pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public void deleteOrderItem(int id) {
		String DELETE_QUERY="Delete from orderItem where OrderItemId=?";
		con=DbConnection.getConnection();
		try {
			PreparedStatement pstmt=con.prepareStatement(DELETE_QUERY);
			pstmt.setInt(1, id);
			
			pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public List<OrderItem> getAllOrderItem() {
		List<OrderItem> list=new ArrayList<>();
		String SELECT_QUERY="select * from orderItem";
		con=DbConnection.getConnection();
		ResultSet res;
		try {
			Statement stmt=con.createStatement();
			res=stmt.executeQuery(SELECT_QUERY);
			while(res.next()) {
				list.add(getOrderItemFromResultset(res));
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return list;
	}
	
	@Override
	public List<OrderItem> getOrderItemsByOrderId(int orderId) {

	    List<OrderItem> list = new ArrayList<>();

	    String SELECT_QUERY =
	            "SELECT * FROM orderItem WHERE OrderId = ?";

	    con = DbConnection.getConnection();

	    try {
	        PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);
	        pstmt.setInt(1, orderId);

	        ResultSet res = pstmt.executeQuery();

	        while (res.next()) {
	            list.add(getOrderItemFromResultset(res));
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return list;
	}

}

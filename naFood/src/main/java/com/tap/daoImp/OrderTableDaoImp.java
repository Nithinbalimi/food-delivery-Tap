package com.tap.daoImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.daoInterfasce.OrderTableDao;
import com.tap.model.OrderTable;
import com.tap.utility.DbConnection;

public class OrderTableDaoImp implements OrderTableDao {

	Connection con=null;
	
	@Override
	public int addOrderTable(OrderTable orderTable) {
		String INSERT_QUERY = "INSERT INTO orderTable "
	            + "(userId, orderDate, totalAmount, status, paymentType, restaurantId) "
	            + "VALUES (?, ?, ?, ?, ?, ?)";
		con=DbConnection.getConnection();
		int orderId=0;
		try {
			PreparedStatement pstmt=con.prepareStatement(INSERT_QUERY , Statement.RETURN_GENERATED_KEYS);
			pstmt.setInt(1, orderTable.getUserId());
			pstmt.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
			pstmt.setDouble(3,orderTable.getTotalAmount());
			pstmt.setString(4,orderTable.getStatus());
			pstmt.setString(5,orderTable.getPaymentType());
			pstmt.setInt(6,orderTable.getRestaurantId());
			pstmt.executeUpdate();
			
			ResultSet res=pstmt.getGeneratedKeys();
			if(res.next()) {
				orderId = res.getInt(1);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return orderId;
	}

	
	
	
	
	
	@Override
	public OrderTable getOrderTable(int id) {
		String SELECT_QUERY="select * from orderTable where orderId=?";
		con=DbConnection.getConnection();
		ResultSet res;
		OrderTable ot=null; 
		try {
			PreparedStatement pstmt=con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1, id);
			res=pstmt.executeQuery();
			while(res.next()) {
				ot=getOrderTableFromResultset(res);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return ot;
	}

	private OrderTable getOrderTableFromResultset(ResultSet res) throws SQLException {
		int orderId=res.getInt("OrderId");
		int userId=res.getInt("UserId");
		Timestamp orderDate=res.getTimestamp("OrderDate");
		double totalAmount=res.getDouble("TotalAmount");
		String status=res.getString("status");
		String paymentType=res.getString("PaymentType");
		int restaurantId=res.getInt("RestaurantId");
		OrderTable ot=new OrderTable(orderId, userId, orderDate, totalAmount, status, paymentType, restaurantId);
		return ot;
	}

	
	
	
	
	
	
	
	@Override
	public void updateOrderTable(OrderTable orderTable) {
		String UPDATE_QUERY="update orderTable set orderDate=?,totalAmount=?,status=?,paymentType=?,RestaurantId=? where orderId=?";
		con=DbConnection.getConnection();
		
		try {
			PreparedStatement pstmt=con.prepareStatement(UPDATE_QUERY);
			pstmt.setTimestamp(1, new Timestamp(System.currentTimeMillis()));
			pstmt.setDouble(2,orderTable.getTotalAmount());
			pstmt.setString(3,orderTable.getStatus());
			pstmt.setString(4,orderTable.getPaymentType());
			pstmt.setInt(5, orderTable.getRestaurantId());
			
			pstmt.setInt(6, orderTable.getOrderId());
			
			pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	
	
	
	
	
	@Override
	public void deleteOrderTable(int id) {
		String DELETE_QUERY="delete from OrderTable where OrderId=?";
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
	public List<OrderTable> getAllOrderTable() {
		List<OrderTable>list=new ArrayList<OrderTable>();
		String SELECT_QUERY="select * from orderTable";
		con=DbConnection.getConnection();
		ResultSet res;
		try {
			Statement stmt=con.createStatement();
			res=stmt.executeQuery(SELECT_QUERY);
			while(res.next()) {
				list.add(getOrderTableFromResultset(res));
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
	}
	
	@Override
	public List<OrderTable> getOrdersByUserId(int userId) {

	    List<OrderTable> list = new ArrayList<>();

	    String SELECT_QUERY =
	            "SELECT * FROM orderTable WHERE userId = ? ORDER BY orderDate DESC";

	    con = DbConnection.getConnection();

	    try {
	        PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);
	        pstmt.setInt(1, userId);

	        ResultSet res = pstmt.executeQuery();

	        while (res.next()) {
	            list.add(getOrderTableFromResultset(res));
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return list;
	}

}

package com.tap.daoImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.daoInterfasce.RestaurantDao;
import com.tap.model.Restaurant;

import com.tap.utility.DbConnection;

public class RestaurantDaoImp implements RestaurantDao
{

	Connection con=null;

	
	@Override
	public void addRestaurant(Restaurant restaurant) {
		String INSERT_QUERY="insert into restaurant(name,cuisineType,deliveryTime,address,Rating,isActive) values (?,?,?,?,?,?)";
		con=DbConnection.getConnection();
		try {
			PreparedStatement pstmt=con.prepareStatement(INSERT_QUERY);
			pstmt.setString(1,restaurant.getName());
			pstmt.setString(2, restaurant.getCuisineType());
			pstmt.setInt(3,restaurant.getDeliveryTime());
			pstmt.setString(4,restaurant.getAddress());
			pstmt.setInt(5,restaurant.getRating());
			pstmt.setBoolean(6,restaurant.isActive());
			
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	
	
	
	
	@Override
	public Restaurant getRestaurant(int restaurantId) {
		String SELECT_QUERY="select * from restaurant where RestaurantId=?";
		con=DbConnection.getConnection();
		ResultSet res;
		Restaurant restaurant=null;
		try {
			PreparedStatement pstmt=con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1,restaurantId);
			res=pstmt.executeQuery();
			while(res.next()) {
				restaurant=getRestaurantFromResultset(res);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return restaurant;
	}
	
	public static Restaurant getRestaurantFromResultset(ResultSet res) throws SQLException {
		int id=res.getInt("Restaurantid");
		String name=res.getString("name");
		String cuisineType=res.getString("cuisineType");
		int deliveryTime=res.getInt("deliveryTime");
		String address=res.getString("address");
		int rating=res.getInt("rating");
		boolean isActive=res.getBoolean("isActive");
		String imagePath=res.getString("imagePath");
		Restaurant restaurant=new Restaurant(id, name, cuisineType, deliveryTime, address, rating, isActive, imagePath);
		return restaurant;
	}
	
	
	
	
	
	@Override
	public void updateRastaurant(Restaurant restaurant) {

		String UPDATE_QUERY="update restaurant set name=?,cuisineType=?,deliveryTime=?,address=?,rating=?,isActive=? where RestaurantId=?";
		con=DbConnection.getConnection();
		
		try {
			PreparedStatement  pstmt = con.prepareStatement(UPDATE_QUERY);
			pstmt.setString(1,restaurant.getName());
			pstmt.setString(2, restaurant.getCuisineType());
			pstmt.setInt(3,restaurant.getDeliveryTime());
			pstmt.setString(4,restaurant.getAddress());
			pstmt.setInt(5,restaurant.getRating());
			pstmt.setBoolean(6,restaurant.isActive());
			
			pstmt.setInt(7, restaurant.getRestaruntId());
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		
		
		
	}
	
	
	
	
	
	
	@Override
	public void deleteRestaurant(int restaurantId) {
		String DELETE_QUERY="delete from restaurant where restaurantId=?";
		con=DbConnection.getConnection();
		try {
			PreparedStatement pstmt=con.prepareStatement(DELETE_QUERY);
			pstmt.setInt(1, restaurantId);
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}	
	}
	
	
	
	
	
	
	@Override
	public List<Restaurant> getAllRestaurant() {
		List<Restaurant> list=new ArrayList<Restaurant>();

		String SELECT_QUERY="select * from restaurant";
		con=DbConnection.getConnection();
		ResultSet res=null;
		try {
			Statement stmt=con.createStatement();
			res=stmt.executeQuery(SELECT_QUERY);
			while(res.next()) {
				list.add(getRestaurantFromResultset(res));
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return list;
	}
	
}

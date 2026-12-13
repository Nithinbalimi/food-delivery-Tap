package com.tap.daoImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.daoInterfasce.MenuDao;
import com.tap.model.Menu;
import com.tap.utility.DbConnection;

public class MenuDaoImp implements MenuDao {

	Connection con=null;

	@Override
	public void addMenu(Menu menu) {
		String INSERT_QUERY="insert into menu(ItemName,Description,Price,IsAvailable,ImagePath,menu_Restaurant_Id) values (?,?,?,?,?,?)";
		con=DbConnection.getConnection();
		try {
			PreparedStatement pstmt=con.prepareStatement(INSERT_QUERY);
			pstmt.setString(1, menu.getItemName());
			pstmt.setString(2, menu.getDescription());
			pstmt.setDouble(3, menu.getPrice());
			pstmt.setBoolean(4, menu.isAvailable());
			pstmt.setString(5,menu.getImagePath());
			pstmt.setInt(6, menu.getMenu_Restaurant_Id());

			pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public Menu getMenu(int id) {
		String SELECT_QUERY="select * from menu where menuId=?";
		con=DbConnection.getConnection();
		ResultSet res=null;
		Menu menu=null;
		try {
			PreparedStatement pstmt=con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1, id);

			res=pstmt.executeQuery();
			while(res.next()) {
				menu=getMenuFromResultSet(res);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return menu;
	}

	private Menu getMenuFromResultSet(ResultSet res) throws SQLException {
		int menuId=res.getInt("MenuId");
		String ItemName=res.getString("itemName");
		String Description=res.getString("Description");
		double price=res.getDouble("price");
		boolean isAvailable=res.getBoolean("isAvailable");
		String imagePath=res.getString("Imagepath");
		int menu_Res_Id=res.getInt("menu_Restaurant_Id");
		Menu menu=new Menu(menuId, ItemName, Description, price, isAvailable, imagePath, menu_Res_Id);
		return menu;
	}

	@Override
	public void updateMenu(Menu menu) {
		String UPDATE_QUERY="update menu set itemName=?,Description=?,price=?,isAvailable=?,Imagepath=?,menu_Restaurant_Id=? where menuId=?";
		con=DbConnection.getConnection();
		try {
			PreparedStatement pstmt=con.prepareStatement(UPDATE_QUERY);
			pstmt.setString(1, menu.getItemName());
			pstmt.setString(2, menu.getDescription());
			pstmt.setDouble(3, menu.getPrice());
			pstmt.setBoolean(4, menu.isAvailable());
			pstmt.setString(5,menu.getImagePath());
			pstmt.setInt(6, menu.getMenu_Restaurant_Id());

			pstmt.setInt(7, menu.getMenuId());
			pstmt.executeUpdate();



		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public void deleteMenu(int id) {
		String DELETE_QUERY="delete from menu where menuid=?";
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
	public List<Menu> getAllMenu() {
		List<Menu> list=new ArrayList<>();
		String SELECT_QUERY="select * from menu";
		con=DbConnection.getConnection();
		ResultSet res=null;
		try {
			Statement stmt=con.createStatement();
			res=stmt.executeQuery(SELECT_QUERY);
			while(res.next()) {
				list.add(getMenuFromResultSet(res));
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}


	@Override
	public List<Menu> getAllMenuByRestaurant(int id) {

		List<Menu> list = new ArrayList<>();

		String SELECT_QUERY =
				"SELECT * FROM menu WHERE menu_Restaurant_Id = ?";

		try {
			con = DbConnection.getConnection();

			PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

			pstmt.setInt(1, id);

			ResultSet res = pstmt.executeQuery();

			while (res.next()) {

				Menu menu = getMenuFromResultSet(res);

				// Add each menu item to the list
				list.add(menu);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}




}

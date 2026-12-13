package com.tap.daoImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.daoInterfasce.UserDao;
import com.tap.model.User;
import com.tap.utility.DbConnection;

public class UserDaoImp implements UserDao
{
	Connection con=null;
	@Override
	public int addUser(User user) {
		String INSERT_QUERY="insert into user(name,password,email,mobile,address,role,createDate,lastLoginDate) values (?,?,?,?,?,?,?,?)";
		con=DbConnection.getConnection();
		int i=0;
		try {
			PreparedStatement pstmt=con.prepareStatement(INSERT_QUERY);
			pstmt.setString(1,user.getName());
			pstmt.setString(2,user.getPassword());
			pstmt.setString(3,user.getEmail());
			pstmt.setLong(4,user.getMobile());
			pstmt.setString(5,user.getAddres());
			pstmt.setString(6,user.getRole());
			pstmt.setTimestamp(7,new Timestamp(System.currentTimeMillis()));
			pstmt.setTimestamp(8,new Timestamp(System.currentTimeMillis()));
			
			i = pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return i;
	}

	@Override
	public User getUser(int id) {
		String SELECT_QUERY="select * from user where id=?";
		con=DbConnection.getConnection();
		ResultSet res;
		User user=null;
		try {
			PreparedStatement pstmt=con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1, id);
			res=pstmt.executeQuery();
			while(res.next()) {
				user=getuserFromResultset(res);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return user;
	}
	

	public static User getuserFromResultset(ResultSet res) throws SQLException {
		int id=res.getInt("id");
		String name=res.getString("name");
		String password=res.getString("password");
		String email=res.getString("email");
		long mobile=res.getLong("mobile");
		String Address=res.getString("address");
		String Role=res.getString("role");
		Timestamp createDate=res.getTimestamp("createDate");
		Timestamp lastLoginDate=res.getTimestamp("lastLoginDate");
		
		User user=new User(id, name, password, email, mobile, Address, Role, createDate, lastLoginDate);
		return user;
		
	}

	@Override
	public void updateUser(User user) {
		String UPDATE_QUERY="update user set name=?,password=?,email=?,mobile=?,address=?,lastloginDate=? where id=?";
		con=DbConnection.getConnection();
		
		try {
			PreparedStatement pstmt=con.prepareStatement(UPDATE_QUERY);
			pstmt.setString(1,user.getName());
			pstmt.setString(2,user.getPassword());
			pstmt.setString(3,user.getEmail());
			pstmt.setLong(4,user.getMobile());
			pstmt.setString(5,user.getAddres());
			pstmt.setTimestamp(6,new Timestamp(System.currentTimeMillis()));
			
			pstmt.setInt(7,user.getId());
			
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public void deleteUser(int id) {
		String DELETE_QUERY="delete from user where id=?";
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
	public List<User> getAllUser() {
		List<User> list=new ArrayList<User>();
		String SELECT_QUERY="select * from user";
		con=DbConnection.getConnection();
		ResultSet res;
		try {
			Statement stmt=con.createStatement();
			res=stmt.executeQuery(SELECT_QUERY);
			while(res.next()) {
				list.add(getuserFromResultset(res));
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return list;
	}
	
	@Override
	public User getUserbyEmail(String email) {
		String SELECT_QUERY = "SELECT * FROM user WHERE email = ?";

	    con = DbConnection.getConnection();

	    ResultSet res;
	    User user = null;

	    try {

	        PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

	        pstmt.setString(1, email);

	        res = pstmt.executeQuery();

	        while (res.next()) {

	            user = getuserFromResultset(res);

	        }

	    } catch (SQLException e) {

	        e.printStackTrace();

	    }

	    return user;
	}

}

package com.tap.daoInterfasce;

import java.util.List;

import com.tap.model.User;

public interface UserDao 
{
	int addUser(User user);
	User getUser(int id);
	void updateUser(User user);
	void deleteUser(int id);
	List<User> getAllUser();
	User getUserbyEmail(String email);
}

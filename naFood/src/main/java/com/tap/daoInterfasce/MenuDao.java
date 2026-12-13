package com.tap.daoInterfasce;

import java.util.List;

import com.tap.model.Menu;

public interface MenuDao {

	void addMenu(Menu menu);
	Menu getMenu(int id);
	void updateMenu(Menu menu);
	void deleteMenu(int id);
	List<Menu> getAllMenu();
	List<Menu> getAllMenuByRestaurant(int id);
}

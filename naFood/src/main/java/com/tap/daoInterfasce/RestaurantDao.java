package com.tap.daoInterfasce;

import java.util.List;

import com.tap.model.Restaurant;


public interface RestaurantDao {

	void addRestaurant(Restaurant restaurant);
	Restaurant getRestaurant(int restaurantId);
	void updateRastaurant(Restaurant restaurant);
	void deleteRestaurant(int restaurantId);
	List<Restaurant> getAllRestaurant();
}

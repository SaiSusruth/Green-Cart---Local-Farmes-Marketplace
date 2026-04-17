package com.GreenCart.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.GreenCart.Model.ProductModel;
import com.GreenCart.Model.Order;
import com.GreenCart.Model.OrderItem;
import com.GreenCart.Model.CartItem;
import com.GreenCart.Model.AddressModel;
import com.GreenCart.Utilities.DBConnection;

public class CustomerDAO {

	public List<ProductModel> getAllProducts() {
		List<ProductModel> products = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			if (con == null) {
				return products;
			}
			
			ensureCategoriesExist(con);
			
			String sql = "SELECT p.pid, p.prod_name, p.price, p.quantity_avail, p.date_added, p.des, p.fid, p.catid, " +
						"COALESCE(c.cname, CASE WHEN p.catid = 1 THEN 'Vegetables' " +
						"WHEN p.catid = 2 THEN 'Fruits' " +
						"WHEN p.catid = 3 THEN 'Dairy' " +
						"WHEN p.catid = 4 THEN 'Grains' " +
						"WHEN p.catid = 5 THEN 'Spices' " +
						"WHEN p.catid = 6 THEN 'Pulses' " +
						"ELSE 'Other' END) as category_name, " +
						"COALESCE(f.fname, uf.name, CONCAT('Farmer ', p.fid)) as farmer_name " +
						"FROM product p " +
						"LEFT JOIN category c ON p.catid = c.catid " +
						"LEFT JOIN farmer f ON p.fid = f.fid " +
						"LEFT JOIN unapproved_farmer uf ON p.fid = uf.fid " +
						"ORDER BY p.prod_name ASC, p.price ASC";
			
			PreparedStatement ps = con.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				ProductModel product = new ProductModel();
				product.setProductId(rs.getInt("pid"));
				product.setProductName(rs.getString("prod_name"));
				product.setPrice(rs.getDouble("price"));
				product.setQuantity(rs.getInt("quantity_avail"));
				product.setCategory(rs.getString("category_name"));
				product.setDescription(rs.getString("des"));
				product.setCreatedDate(rs.getString("date_added"));
				product.setFarmerId(rs.getInt("fid"));
				product.setFarmerName(rs.getString("farmer_name"));
				products.add(product);
			}
			
			rs.close();
			ps.close();
		} catch (SQLException e) {
			try {
				products = getAllProductsSimple();
			} catch (Exception e2) {
				e2.printStackTrace();
			}
		} catch (Exception e) {
			try {
				products = getAllProductsSimple();
			} catch (Exception e2) {
				e2.printStackTrace();
			}
		}
		
		return products;
	}
	
	private void ensureCategoriesExist(Connection con) {
		try {
			// Check if categories exist
			String checkSql = "SELECT COUNT(*) as count FROM category";
			PreparedStatement checkPs = con.prepareStatement(checkSql);
			ResultSet checkRs = checkPs.executeQuery();
			
			if (checkRs.next() && checkRs.getInt("count") == 0) {
				
				// Insert default categories
				String[] categories = {"Vegetables", "Fruits", "Dairy", "Grains", "Spices", "Pulses"};
				for (int i = 0; i < categories.length; i++) {
					try {
						String insertSql = "INSERT INTO category (catid, cname) VALUES (?, ?)";
						PreparedStatement insertPs = con.prepareStatement(insertSql);
						insertPs.setInt(1, i + 1);
						insertPs.setString(2, categories[i]);
						insertPs.executeUpdate();
						insertPs.close();
					} catch (SQLException e) {
						// Continue with other categories
					}
				}
			}
			
			checkRs.close();
			checkPs.close();
		} catch (SQLException e) {
			// Continue anyway, the main query will handle missing categories
		}
	}
	
	private List<ProductModel> getAllProductsSimple() {
		List<ProductModel> products = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			if (con == null) {
				return products;
			}
			
			String sql = "SELECT pid, prod_name, price, quantity_avail, date_added, des, fid, catid FROM product ORDER BY prod_name ASC, price ASC";
			
			PreparedStatement ps = con.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				ProductModel product = new ProductModel();
				product.setProductId(rs.getInt("pid"));
				product.setProductName(rs.getString("prod_name"));
				product.setPrice(rs.getDouble("price"));
				product.setQuantity(rs.getInt("quantity_avail"));
				
				// Set category based on catid - comprehensive mapping
				int catid = rs.getInt("catid");
				String category = "Other";
				switch (catid) {
					case 1: category = "Vegetables"; break;
					case 2: category = "Fruits"; break;
					case 3: category = "Dairy"; break;
					case 4: category = "Grains"; break;
					case 5: category = "Spices"; break;
					case 6: category = "Pulses"; break;
					default: category = "Other"; break;
				}
				product.setCategory(category);
				
				product.setDescription(rs.getString("des"));
				product.setCreatedDate(rs.getString("date_added"));
				product.setFarmerId(rs.getInt("fid"));
				product.setFarmerName("Farmer " + rs.getInt("fid"));
				products.add(product);
			}
			
			rs.close();
			ps.close();
		} catch (SQLException e) {
			e.printStackTrace();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return products;
	}
	
	public Map<String, List<ProductModel>> getProductsGroupedByName() {
		List<ProductModel> allProducts = getAllProducts();
		Map<String, List<ProductModel>> groupedProducts = new HashMap<>();
		
		for (ProductModel product : allProducts) {
			String productName = product.getProductName();
			if (productName != null && !productName.trim().isEmpty()) {
				if (!groupedProducts.containsKey(productName)) {
					groupedProducts.put(productName, new ArrayList<>());
				}
				groupedProducts.get(productName).add(product);
			}
		}
		
		return groupedProducts;
	}
	
	/**
	 * Get customer ID by username
	 * @param username the customer's username
	 * @return customer ID or -1 if not found
	 */
	public int getCustomerId(String username) {
		int customerId = -1;
		try {
			Connection con = DBConnection.getConnection();
			if (con == null) {
				System.out.println("Database connection failed in getCustomerId");
				return customerId;
			}
			
			System.out.println("Looking for customer with username: " + username);
			
			String sql = "SELECT cid FROM customer WHERE username = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, username);
			ResultSet rs = ps.executeQuery();
			
			if (rs.next()) {
				customerId = rs.getInt("cid");
				System.out.println("Found customer ID: " + customerId);
			} else {
				System.out.println("No customer found with username: " + username);
			}
			
			rs.close();
			ps.close();
			con.close();
		} catch (SQLException e) {
			System.out.println("SQL Exception in getCustomerId: " + e.getMessage());
			e.printStackTrace();
		}
		return customerId;
	}
	
	/**
	 * Get all orders for a customer
	 * @param customerId the customer's ID
	 * @return list of orders with their items
	 */
	public List<Order> getCustomerOrders(int customerId) {
		List<Order> orders = new ArrayList<>();
		
		try {
			Connection con = DBConnection.getConnection();
			if (con == null) {
				System.out.println("Database connection failed");
				return orders;
			}
			
			System.out.println("Querying orders for customer ID: " + customerId);
			
			// Get main order details
			String orderSql = "SELECT o.oid, o.order_date, o.delivery_status, o.payment_mode, o.total_amount " +
							"FROM orders o " +
							"WHERE o.cid = ? " +
							"ORDER BY o.order_date DESC";
			
			System.out.println("SQL Query: " + orderSql);
			
			PreparedStatement orderPs = con.prepareStatement(orderSql);
			orderPs.setInt(1, customerId);
			ResultSet orderRs = orderPs.executeQuery();
			
			int orderCount = 0;
			while (orderRs.next()) {
				orderCount++;
				Order order = new Order();
				order.setOrderId(orderRs.getInt("oid"));
				order.setOrderDate(orderRs.getDate("order_date"));
				order.setDeliveryStatus(orderRs.getString("delivery_status"));
				order.setPaymentMode(orderRs.getString("payment_mode"));
				order.setTotalAmount(orderRs.getDouble("total_amount"));
				order.setCustomerId(customerId);
				
				System.out.println("Found order: " + order.getOrderId() + " with status: " + order.getDeliveryStatus());
				
				// Get order items for this order
				List<OrderItem> items = getOrderItems(orderRs.getInt("oid"), con);
				order.setOrderItems(items);
				
				orders.add(order);
			}
			
			System.out.println("Total orders found: " + orderCount);
			
			orderRs.close();
			orderPs.close();
			con.close();
			
		} catch (SQLException e) {
			System.out.println("SQL Exception in getCustomerOrders: " + e.getMessage());
			e.printStackTrace();
		}
		
		return orders;
	}
	
	/**
	 * Get order items for a specific order
	 * @param orderId the order ID
	 * @param con the database connection
	 * @return list of order items
	 */
	private List<OrderItem> getOrderItems(int orderId, Connection con) {
		List<OrderItem> items = new ArrayList<>();
		
		try {
			String itemSql = "SELECT oi.pid, oi.quantity, oi.price_per_unit, oi.total_price, p.prod_name " +
						   "FROM order_item oi " +
						   "JOIN product p ON oi.pid = p.pid " +
						   "WHERE oi.oid = ?";
			
			PreparedStatement itemPs = con.prepareStatement(itemSql);
			itemPs.setInt(1, orderId);
			ResultSet itemRs = itemPs.executeQuery();
			
			while (itemRs.next()) {
				OrderItem item = new OrderItem();
				item.setProductId(itemRs.getInt("pid"));
				item.setProductName(itemRs.getString("prod_name"));
				item.setQuantity(itemRs.getInt("quantity"));
				item.setPricePerUnit(itemRs.getDouble("price_per_unit"));
				item.setTotalPrice(itemRs.getDouble("total_price"));
				item.setOrderId(orderId);
				
				items.add(item);
			}
			
			itemRs.close();
			itemPs.close();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return items;
	}
	
	/**
	 * Store a new order in the database
	 * @param customerId the customer ID
	 * @param totalAmount the total order amount
	 * @param paymentMode the payment mode
	 * @param orderItems the list of cart items
	 * @return the generated order ID or -1 if failed
	 */
	public int storeOrder(int customerId, double totalAmount, String paymentMode, List<CartItem> orderItems) {
		int orderId = -1;
		Connection con = null;
		try {
			con = DBConnection.getConnection();
			con.setAutoCommit(false); // Start transaction
			
			// Insert main order - only one order record for all items
			String orderSql = "INSERT INTO orders (cid, total_amount, payment_mode, order_date, delivery_status) VALUES (?, ?, ?, NOW(), 'pending')";
			PreparedStatement orderPs = con.prepareStatement(orderSql, PreparedStatement.RETURN_GENERATED_KEYS);
			orderPs.setInt(1, customerId);
			orderPs.setDouble(2, totalAmount);
			orderPs.setString(3, paymentMode);
			
			int result = orderPs.executeUpdate();
			if (result > 0) {
				// Get the generated order ID
				ResultSet generatedKeys = orderPs.getGeneratedKeys();
				if (generatedKeys.next()) {
					orderId = generatedKeys.getInt(1);
					
					// Insert order items
					String itemSql = "INSERT INTO order_item (oid, pid, fid, quantity, price_per_unit, total_price) VALUES (?, ?, ?, ?, ?, ?)";
					PreparedStatement itemPs = con.prepareStatement(itemSql);
					
					// Update product quantities
					String updateProductSql = "UPDATE product SET quantity_avail = quantity_avail - ? WHERE pid = ?";
					PreparedStatement updateProductPs = con.prepareStatement(updateProductSql);
					
					for (CartItem item : orderItems) {
						// Get farmer ID for this product
						int farmerId = getFarmerIdForProduct(item.getProductId());
						
						// Insert order item
						itemPs.setInt(1, orderId);
						itemPs.setInt(2, item.getProductId());
						itemPs.setInt(3, farmerId);
						itemPs.setInt(4, item.getQuantity());
						itemPs.setDouble(5, item.getPrice());
						itemPs.setDouble(6, item.getTotalPrice());
						itemPs.executeUpdate();
						
						// Update product quantity
						updateProductPs.setInt(1, item.getQuantity());
						updateProductPs.setInt(2, item.getProductId());
						updateProductPs.executeUpdate();
					}
					
					itemPs.close();
					updateProductPs.close();
				}
				generatedKeys.close();
			}
			
			con.commit(); // Commit transaction
			orderPs.close();
			
		} catch (SQLException e) {
			try {
				if (con != null) {
					con.rollback(); // Rollback on error
				}
			} catch (SQLException rollbackEx) {
				rollbackEx.printStackTrace();
			}
			e.printStackTrace();
		} finally {
			try {
				if (con != null) {
					con.setAutoCommit(true);
					con.close();
				}
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
		return orderId;
	}
	
	/**
	 * Get farmer ID for a specific product
	 * @param productId the product ID
	 * @return the farmer ID or 1 as default
	 */
	public int getFarmerIdForProduct(int productId) {
		int farmerId = 1; // Default farmer ID
		try {
			Connection con = DBConnection.getConnection();
			String sql = "SELECT fid FROM product WHERE pid = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, productId);
			ResultSet rs = ps.executeQuery();
			
			if (rs.next()) {
				farmerId = rs.getInt("fid");
			}
			
			rs.close();
			ps.close();
			con.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return farmerId;
	}
	
	/**
	 * Get customer address by customer ID
	 * @param customerId the customer ID
	 * @return AddressModel or null if not found
	 */
	public AddressModel getCustomerAddress(int customerId) {
		AddressModel address = null;
		try {
			Connection con = DBConnection.getConnection();
			String sql = "SELECT address FROM customer WHERE cid = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, customerId);
			ResultSet rs = ps.executeQuery();
			
			if (rs.next()) {
				String addressStr = rs.getString("address");
				if (addressStr != null && !addressStr.trim().isEmpty() && !"Address to be updated".equals(addressStr)) {
					// Parse the stored address string (assuming it's stored as a formatted string)
					address = parseAddressString(addressStr);
					if (address != null) {
						address.setCustomerId(customerId);
					}
				}
			}
			
			rs.close();
			ps.close();
			con.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return address;
	}
	
	/**
	 * Update customer address
	 * @param customerId the customer ID
	 * @param address the address to update
	 * @return true if successful, false otherwise
	 */
	public boolean updateCustomerAddress(int customerId, AddressModel address) {
		try {
			Connection con = DBConnection.getConnection();
			String addressStr = formatAddressString(address);
			String sql = "UPDATE customer SET address = ? WHERE cid = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, addressStr);
			ps.setInt(2, customerId);
			
			int result = ps.executeUpdate();
			ps.close();
			con.close();
			
			return result > 0;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}
	
	/**
	 * Check if customer has a valid address
	 * @param customerId the customer ID
	 * @return true if customer has a valid address, false otherwise
	 */
	public boolean hasValidAddress(int customerId) {
		try {
			Connection con = DBConnection.getConnection();
			String sql = "SELECT address FROM customer WHERE cid = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, customerId);
			ResultSet rs = ps.executeQuery();
			
			if (rs.next()) {
				String address = rs.getString("address");
				rs.close();
				ps.close();
				con.close();
				return address != null && !address.trim().isEmpty() && !"Address to be updated".equals(address);
			}
			
			rs.close();
			ps.close();
			con.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}
	
	/**
	 * Delete customer address
	 * @param customerId the customer ID
	 * @return true if successful, false otherwise
	 */
	public boolean deleteCustomerAddress(int customerId) {
		try {
			Connection con = DBConnection.getConnection();
			String sql = "UPDATE customer SET address = 'Address to be updated' WHERE cid = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, customerId);
			
			int result = ps.executeUpdate();
			ps.close();
			con.close();
			
			return result > 0;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}
	
	/**
	 * Parse address string from database format
	 * @param addressStr the address string from database
	 * @return AddressModel or null if parsing fails
	 */
	private AddressModel parseAddressString(String addressStr) {
		try {
			// Assuming address is stored as: "Street, City, State PostalCode, Country"
			String[] parts = addressStr.split(",");
			if (parts.length >= 3) {
				AddressModel address = new AddressModel();
				address.setStreetAddress(parts[0].trim());
				address.setCity(parts[1].trim());
				
				// Handle state and postal code (they might be together)
				String statePostal = parts[2].trim();
				String[] statePostalParts = statePostal.split("\\s+");
				if (statePostalParts.length >= 2) {
					// Last part is postal code, rest is state
					String postalCode = statePostalParts[statePostalParts.length - 1];
					String state = statePostal.substring(0, statePostal.lastIndexOf(" ")).trim();
					address.setState(state);
					address.setPostalCode(postalCode);
				} else {
					address.setState(statePostal);
				}
				
				if (parts.length >= 4) {
					address.setCountry(parts[3].trim());
				} else {
					address.setCountry("India"); // Default country
				}
				
				return address;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}
	
	/**
	 * Format address to string for database storage
	 * @param address the AddressModel to format
	 * @return formatted address string
	 */
	private String formatAddressString(AddressModel address) {
		StringBuilder sb = new StringBuilder();
		if (address.getStreetAddress() != null && !address.getStreetAddress().trim().isEmpty()) {
			sb.append(address.getStreetAddress().trim());
		}
		if (address.getCity() != null && !address.getCity().trim().isEmpty()) {
			if (sb.length() > 0) sb.append(", ");
			sb.append(address.getCity().trim());
		}
		if (address.getState() != null && !address.getState().trim().isEmpty()) {
			if (sb.length() > 0) sb.append(", ");
			sb.append(address.getState().trim());
		}
		if (address.getPostalCode() != null && !address.getPostalCode().trim().isEmpty()) {
			if (sb.length() > 0) sb.append(" ");
			sb.append(address.getPostalCode().trim());
		}
		if (address.getCountry() != null && !address.getCountry().trim().isEmpty()) {
			if (sb.length() > 0) sb.append(", ");
			sb.append(address.getCountry().trim());
		}
		return sb.toString();
	}
}

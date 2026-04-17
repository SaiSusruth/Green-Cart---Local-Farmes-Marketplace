package com.GreenCart.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.GreenCart.Model.CheckRatingModel;
import com.GreenCart.Model.InvManagementModel;
import com.GreenCart.Model.ProductModel;
import com.GreenCart.Utilities.DBConnection;
import com.GreenCart.Model.Order;
import com.GreenCart.Model.OrderItem;

public class FarmerDAO {

	public int getFarmerIdByUsername(String username) {
		try {
			Connection con = DBConnection.getConnection();
			String sql = "SELECT fid FROM farmer WHERE username = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, username);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				int farmerId = rs.getInt("fid");
				return farmerId;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return -1;
	}

	public boolean addProducts(ProductModel pm) {
		try {
			Connection con = DBConnection.getConnection();

			int categoryId = getCategoryId(pm.getCategory());

			String sql = "INSERT INTO product (prod_name, price, quantity_avail, date_added, des, fid, catid) VALUES (?, ?, ?, CURDATE(), ?, ?, ?)";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, pm.getProductName());
			ps.setDouble(2, pm.getPrice());
			ps.setInt(3, (int) pm.getQuantity());
			ps.setString(4, pm.getDescription() != null ? pm.getDescription() : "");
			ps.setInt(5, pm.getFarmerId());
			ps.setInt(6, categoryId);

			int result = ps.executeUpdate();
			if (result > 0) {
				return true;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	private int getCategoryId(String categoryName) {
		try {
			Connection con = DBConnection.getConnection();

			String sql = "SELECT catid FROM category WHERE cname = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, categoryName);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				int categoryId = rs.getInt("catid");
				return categoryId;
			}

			sql = "INSERT INTO category (cname) VALUES (?)";
			ps = con.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);
			ps.setString(1, categoryName);
			ps.executeUpdate();

			rs = ps.getGeneratedKeys();
			if (rs.next()) {
				int newCategoryId = rs.getInt(1);
				return newCategoryId;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return 1;
	}

	public List<String> getAllCategories() {
		List<String> categories = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			
			if (con == null) {
				return categories;
			}
			String sql = "SELECT cname FROM category ORDER BY cname ASC";
			
			PreparedStatement ps = con.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			
			while (rs.next()) {
				String categoryName = rs.getString("cname");
				categories.add(categoryName);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return categories;
	}

	public List<InvManagementModel> getInventoryList() {
		List<InvManagementModel> inventoryList = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			
			if (con == null) {
				return inventoryList;
			}
			
			String sql = "SELECT p.*, c.cname as category_name FROM product p LEFT JOIN category c ON p.catid = c.catid";
			
			PreparedStatement ps = con.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			
			while (rs.next()) {
				InvManagementModel item = new InvManagementModel();
				item.setPid(rs.getInt("pid"));
				item.setProdName(rs.getString("prod_name"));
				item.setPrice(rs.getDouble("price"));
				item.setFid(rs.getInt("fid"));
				item.setQuantityAdded(rs.getDouble("quantity_avail"));
				item.setDateAdded(rs.getDate("date_added").toString());
				item.setCategoryId(rs.getInt("catid"));
				item.setCategoryName(rs.getString("category_name"));
				inventoryList.add(item);
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return inventoryList;
	}

	public boolean deleteProduct(int pid) {
		try {
			Connection con = DBConnection.getConnection();
			String sql = "DELETE FROM product WHERE pid = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, pid);
			
			int result = ps.executeUpdate();
			if (result > 0) {
				return true;
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}
	
	public boolean isProductOwner(int pid, int farmerId) {
		try {
			Connection con = DBConnection.getConnection();
			String sql = "SELECT COUNT(*) as count FROM product WHERE pid = ? AND fid = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, pid);
			ps.setInt(2, farmerId);
			
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				int count = rs.getInt("count");
				boolean isOwner = count > 0;
				return isOwner;
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}
	
	public InvManagementModel getProductById(int pid) {
		try {
			Connection con = DBConnection.getConnection();
			String sql = "SELECT p.*, c.cname as category_name FROM product p LEFT JOIN category c ON p.catid = c.catid WHERE p.pid = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, pid);
			
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				InvManagementModel item = new InvManagementModel();
				item.setPid(rs.getInt("pid"));
				item.setProdName(rs.getString("prod_name"));
				item.setPrice(rs.getDouble("price"));
				item.setFid(rs.getInt("fid"));
				item.setQuantityAdded(rs.getDouble("quantity_avail"));
				item.setDateAdded(rs.getDate("date_added").toString());
				item.setCategoryId(rs.getInt("catid"));
				item.setCategoryName(rs.getString("category_name"));
				return item;
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
	
	public boolean updateProduct(InvManagementModel product) {
		try {
			Connection con = DBConnection.getConnection();
			String sql = "UPDATE product SET prod_name = ?, price = ?, quantity_avail = ?, catid = ? WHERE pid = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, product.getProdName());
			ps.setDouble(2, product.getPrice());
			ps.setDouble(3, product.getQuantityAdded());
			ps.setInt(4, product.getCategoryId());
			ps.setInt(5, product.getPid());
			
			int result = ps.executeUpdate();
			if (result > 0) {
				return true;
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	public int getCategoryIdByName(String categoryName) {
		try {
			Connection con = DBConnection.getConnection();
			String sql = "SELECT catid FROM category WHERE cname = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, categoryName);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				int categoryId = rs.getInt("catid");
				return categoryId;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return 1; // Default category ID
	}
	
	public String getCategoryNameById(int categoryId) {
		try {
			Connection con = DBConnection.getConnection();
			String sql = "SELECT cname FROM category WHERE catid = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, categoryId);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				String categoryName = rs.getString("cname");
				return categoryName;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return "Unknown Category"; // Default category name
	}
	
	// Get delivered orders for products sold by a specific farmer
	public List<Order> getDeliveredOrdersByFarmer(String username) {
		List<Order> deliveredOrders = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			
			if (con == null) {
				return deliveredOrders;
			}
			
			// First get the farmer ID from username
			int farmerId = getFarmerIdByUsername(username);
			if (farmerId == -1) {
				return deliveredOrders; // Return empty list if farmer not found
			}
			
			// Get orders that contain products from this farmer and have "delivered" status
			String sql = "SELECT DISTINCT o.oid, o.cid, o.order_date, o.delivery_status, o.payment_mode, o.total_amount, " +
						"c.cname as customer_name " +
						"FROM orders o " +
						"JOIN order_item oi ON o.oid = oi.oid " +
						"JOIN product p ON oi.pid = p.pid " +
						"JOIN customer c ON o.cid = c.cid " +
						"WHERE p.fid = ? AND o.delivery_status = 'delivered' " +
						"ORDER BY o.order_date DESC";
			
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, farmerId);
			ResultSet rs = ps.executeQuery();
			
			while (rs.next()) {
				Order order = new Order();
				order.setOrderId(rs.getInt("oid"));
				order.setCustomerId(rs.getInt("cid"));
				order.setCustomerName(rs.getString("customer_name"));
				order.setOrderDate(rs.getDate("order_date"));
				order.setDeliveryStatus(rs.getString("delivery_status"));
				order.setPaymentMode(rs.getString("payment_mode"));
				order.setTotalAmount(rs.getDouble("total_amount"));
				
				// Get order items for this order (only products from this farmer)
				List<OrderItem> items = getFarmerOrderItems(rs.getInt("oid"), farmerId, con);
				order.setOrderItems(items);
				
				deliveredOrders.add(order);
			}
			
			rs.close();
			ps.close();
			con.close();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return deliveredOrders;
	}
	
	/**
	 * Get order items for a specific order that belong to a specific farmer
	 * @param orderId the order ID
	 * @param farmerId the farmer ID
	 * @param con the database connection
	 * @return list of order items
	 */
	private List<OrderItem> getFarmerOrderItems(int orderId, int farmerId, Connection con) {
		List<OrderItem> items = new ArrayList<>();
		
		try {
			String itemSql = "SELECT oi.oiid, oi.oid, oi.pid, oi.quantity, oi.price_per_unit, oi.total_price, " +
						   "p.prod_name " +
						   "FROM order_item oi " +
						   "JOIN product p ON oi.pid = p.pid " +
						   "WHERE oi.oid = ? AND p.fid = ?";
			
			PreparedStatement itemPs = con.prepareStatement(itemSql);
			itemPs.setInt(1, orderId);
			itemPs.setInt(2, farmerId);
			ResultSet itemRs = itemPs.executeQuery();
			
			while (itemRs.next()) {
				OrderItem item = new OrderItem();
				item.setOrderItemId(itemRs.getInt("oiid"));
				item.setOrderId(itemRs.getInt("oid"));
				item.setProductId(itemRs.getInt("pid"));
				item.setProductName(itemRs.getString("prod_name"));
				item.setQuantity(itemRs.getInt("quantity"));
				item.setPricePerUnit(itemRs.getDouble("price_per_unit"));
				item.setTotalPrice(itemRs.getDouble("total_price"));
				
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
	 * Get all order items for products sold by a specific farmer
	 * @param username the farmer's username
	 * @return list of all order items with order details
	 */
	public List<OrderItem> getAllOrderItemsByFarmer(String username) {
		List<OrderItem> allOrderItems = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			
			if (con == null) {
				return allOrderItems;
			}
			
			// First get the farmer ID from username
			int farmerId = getFarmerIdByUsername(username);
			if (farmerId == -1) {
				return allOrderItems; // Return empty list if farmer not found
			}
			
			String sql = "SELECT oi.oiid, oi.oid, oi.pid, oi.quantity, oi.price_per_unit, oi.total_price, " +
						"p.prod_name, o.order_date, o.delivery_status, o.payment_mode, o.total_amount, " +
						"c.cname as customer_name " +
						"FROM order_item oi " +
						"JOIN product p ON oi.pid = p.pid " +
						"JOIN orders o ON oi.oid = o.oid " +
						"JOIN customer c ON o.cid = c.cid " +
						"WHERE p.fid = ? " +
						"ORDER BY o.order_date DESC, oi.oiid ASC";
			
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, farmerId);
			ResultSet rs = ps.executeQuery();
			
			while (rs.next()) {
				OrderItem item = new OrderItem();
				item.setOrderItemId(rs.getInt("oiid"));
				item.setOrderId(rs.getInt("oid"));
				item.setProductId(rs.getInt("pid"));
				item.setProductName(rs.getString("prod_name"));
				item.setQuantity(rs.getInt("quantity"));
				item.setPricePerUnit(rs.getDouble("price_per_unit"));
				item.setTotalPrice(rs.getDouble("total_price"));
				
				allOrderItems.add(item);
			}
			
			rs.close();
			ps.close();
			con.close();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return allOrderItems;
	}
	
	/**
	 * Get order items by delivery status for a specific farmer
	 * @param username the farmer's username
	 * @param status the delivery status (e.g., "pending", "processing", "shipped", "delivered")
	 * @return list of order items with the specified status
	 */
	public List<OrderItem> getOrderItemsByStatus(String username, String status) {
		List<OrderItem> orderItems = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			
			if (con == null) {
				return orderItems;
			}
			
			// First get the farmer ID from username
			int farmerId = getFarmerIdByUsername(username);
			if (farmerId == -1) {
				return orderItems; // Return empty list if farmer not found
			}
			
			String sql = "SELECT oi.oiid, oi.oid, oi.pid, oi.quantity, oi.price_per_unit, oi.total_price, " +
						"p.prod_name, o.order_date, o.delivery_status, o.payment_mode, o.total_amount, " +
						"c.cname as customer_name " +
						"FROM order_item oi " +
						"JOIN product p ON oi.pid = p.pid " +
						"JOIN orders o ON oi.oid = o.oid " +
						"JOIN customer c ON o.cid = c.cid " +
						"WHERE p.fid = ? AND o.delivery_status = ? " +
						"ORDER BY o.order_date DESC, oi.oiid ASC";
			
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, farmerId);
			ps.setString(2, status);
			ResultSet rs = ps.executeQuery();
			
			while (rs.next()) {
				OrderItem item = new OrderItem();
				item.setOrderItemId(rs.getInt("oiid"));
				item.setOrderId(rs.getInt("oid"));
				item.setProductId(rs.getInt("pid"));
				item.setProductName(rs.getString("prod_name"));
				item.setQuantity(rs.getInt("quantity"));
				item.setPricePerUnit(rs.getDouble("price_per_unit"));
				item.setTotalPrice(rs.getDouble("total_price"));
				
				orderItems.add(item);
				}
			
			rs.close();
			ps.close();
			con.close();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return orderItems;
	}
	
	/**
	 * Get pending order items for a specific farmer
	 * @param username the farmer's username
	 * @return list of pending order items
	 */
	public List<OrderItem> getPendingOrderItems(String username) {
		return getOrderItemsByStatus(username, "pending");
	}
	
	/**
	 * Get processing order items for a specific farmer
	 * @param username the farmer's username
	 * @return list of processing order items
	 */
	public List<OrderItem> getProcessingOrderItems(String username) {
		return getOrderItemsByStatus(username, "processing");
	}
	
	/**
	 * Get shipped order items for a specific farmer
	 * @param username the farmer's username
	 * @return list of shipped order items
	 */
	public List<OrderItem> getShippedOrderItems(String username) {
		return getOrderItemsByStatus(username, "shipped");
	}
	
	/**
	 * Get detailed order items with customer and order information for a specific farmer
	 * @param username the farmer's username
	 * @return list of detailed order items
	 */
	public List<OrderItem> getDetailedOrderItemsByFarmer(String username) {
		List<OrderItem> detailedOrderItems = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			
			if (con == null) {
				return detailedOrderItems;
			}
			
			// First get the farmer ID from username
			int farmerId = getFarmerIdByUsername(username);
			if (farmerId == -1) {
				return detailedOrderItems; // Return empty list if farmer not found
			}
			
			String sql = "SELECT oi.oiid, oi.oid, oi.pid, oi.quantity, oi.price_per_unit, oi.total_price, " +
						"p.prod_name, p.price as product_price, " +
						"o.order_date, o.delivery_status, o.payment_mode, o.total_amount, " +
						"c.cname as customer_name, c.cphone as customer_phone, c.caddress as customer_address " +
						"FROM order_item oi " +
						"JOIN product p ON oi.pid = p.pid " +
						"JOIN orders o ON oi.oid = o.oid " +
						"JOIN customer c ON o.cid = c.cid " +
						"WHERE p.fid = ? " +
						"ORDER BY o.order_date DESC, oi.oiid ASC";
			
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, farmerId);
			ResultSet rs = ps.executeQuery();
			
			while (rs.next()) {
				OrderItem item = new OrderItem();
				item.setOrderItemId(rs.getInt("oiid"));
				item.setOrderId(rs.getInt("oid"));
				item.setProductId(rs.getInt("pid"));
				item.setProductName(rs.getString("prod_name"));
				item.setQuantity(rs.getInt("quantity"));
				item.setPricePerUnit(rs.getDouble("price_per_unit"));
				item.setTotalPrice(rs.getDouble("total_price"));
				
				detailedOrderItems.add(item);
			}
			
			rs.close();
			ps.close();
			con.close();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return detailedOrderItems;
	}
	
	/**
	 * Get order items summary statistics for a specific farmer
	 * @param username the farmer's username
	 * @return array with [totalOrders, totalItems, totalRevenue, pendingOrders, processingOrders, shippedOrders, deliveredOrders]
	 */
	public int[] getOrderItemsSummary(String username) {
		int[] summary = {0, 0, 0, 0, 0, 0, 0}; // Initialize all to 0
		try {
			Connection con = DBConnection.getConnection();
			
			if (con == null) {
				return summary;
			}
			
			// First get the farmer ID from username
			int farmerId = getFarmerIdByUsername(username);
			if (farmerId == -1) {
				return summary; // Return empty summary if farmer not found
			}
			
			String sql = "SELECT " +
						"COUNT(DISTINCT o.oid) as total_orders, " +
						"COUNT(oi.oiid) as total_items, " +
						"SUM(oi.total_price) as total_revenue, " +
						"SUM(CASE WHEN o.delivery_status = 'pending' THEN 1 ELSE 0 END) as pending_orders, " +
						"SUM(CASE WHEN o.delivery_status = 'processing' THEN 1 ELSE 0 END) as processing_orders, " +
						"SUM(CASE WHEN o.delivery_status = 'shipped' THEN 1 ELSE 0 END) as shipped_orders, " +
						"SUM(CASE WHEN o.delivery_status = 'delivered' THEN 1 ELSE 0 END) as delivered_orders " +
						"FROM order_item oi " +
						"JOIN product p ON oi.pid = p.pid " +
						"JOIN orders o ON oi.oid = o.oid " +
						"WHERE p.fid = ?";
			
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, farmerId);
			ResultSet rs = ps.executeQuery();
			
			if (rs.next()) {
				summary[0] = rs.getInt("total_orders");
				summary[1] = rs.getInt("total_items");
				summary[2] = (int) rs.getDouble("total_revenue");
				summary[3] = rs.getInt("pending_orders");
				summary[4] = rs.getInt("processing_orders");
				summary[5] = rs.getInt("shipped_orders");
				summary[6] = rs.getInt("delivered_orders");
			}
			
			rs.close();
			ps.close();
			con.close();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return summary;
	}
	
	public List<CheckRatingModel> getRatingsByFarmerId(int fid) {
	    List<CheckRatingModel> ratings = new ArrayList<>();
	    try {
	        Connection con = DBConnection.getConnection();
	        String sql = "SELECT * FROM rating WHERE fid = ?";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, fid);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            CheckRatingModel r = new CheckRatingModel();
	            r.setRatingId(rs.getInt("rid"));
	            r.setDescription(rs.getString("rdes"));
	            r.setRating(rs.getInt("rating"));
	            r.setFarmerId(rs.getInt("fid"));
	            ratings.add(r);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return ratings;
	}

	public List<CheckRatingModel> getFarmerRatings() {
	    List<CheckRatingModel> ratings = new ArrayList<>();
	    try {
	        Connection con = DBConnection.getConnection();
	        String sql = "SELECT * FROM rating";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            CheckRatingModel r = new CheckRatingModel();
	            r.setRatingId(rs.getInt("rid"));
	            r.setDescription(rs.getString("rdes"));
	            r.setRating(rs.getInt("rating"));
	            r.setFarmerId(rs.getInt("fid"));
	            ratings.add(r);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return ratings;
	}

	public List<InvManagementModel> getInventoryListByFarmer(String username) {
		List<InvManagementModel> inventoryList = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			
			if (con == null) {
				return inventoryList;
			}
			
			// First get the farmer ID from username
			int farmerId = getFarmerIdByUsername(username);
			if (farmerId == -1) {
				return inventoryList; // Return empty list if farmer not found
			}
			
			String sql = "SELECT p.*, c.cname as category_name FROM product p LEFT JOIN category c ON p.catid = c.catid WHERE p.fid = ?";
			
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, farmerId);
			ResultSet rs = ps.executeQuery();
			
			while (rs.next()) {
				InvManagementModel item = new InvManagementModel();
				item.setPid(rs.getInt("pid"));
				item.setProdName(rs.getString("prod_name"));
				item.setPrice(rs.getDouble("price"));
				item.setFid(rs.getInt("fid"));
				item.setQuantityAdded(rs.getDouble("quantity_avail"));
				item.setDateAdded(rs.getDate("date_added").toString());
				item.setCategoryId(rs.getInt("catid"));
				item.setCategoryName(rs.getString("category_name"));
				inventoryList.add(item);
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return inventoryList;
	}

}

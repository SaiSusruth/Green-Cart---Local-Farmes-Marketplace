package com.GreenCart.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.GreenCart.Model.FarmerApprovalModel;
import com.GreenCart.Model.Order;
import com.GreenCart.Model.OrderItem;
import com.GreenCart.Utilities.DBConnection;

public class AdminDAO {

	public List<FarmerApprovalModel> approvalfarmer() {
	    List<FarmerApprovalModel> farmers = new ArrayList<>();
	    Connection con = null;
	    PreparedStatement ps = null;
	    ResultSet rs = null;
	    
	    try {
	        con = DBConnection.getConnection();
        // Only show truly pending approvals (NULL or explicitly 'pending'), exclude rejected
        String sql = "SELECT * FROM unapproved_farmer WHERE is_approved IS NULL OR is_approved = 'pending'";
	        ps = con.prepareStatement(sql);
	        rs = ps.executeQuery();
	        
	        while (rs.next()) {
	            FarmerApprovalModel farmer = new FarmerApprovalModel();
	            farmer.setFid(rs.getInt("fid"));
	            farmer.setName(rs.getString("name"));
	            farmer.setMobileNo(rs.getString("mobile_no"));
	            farmer.setEmail(rs.getString("email"));
	            farmer.setUsername(rs.getString("username"));
	            farmer.setPassword(rs.getString("password"));
	            // Handle null dob
	            java.sql.Date dob = rs.getDate("dob");
	            farmer.setDob(dob != null ? dob.toString() : "");
	            farmer.setGovId(rs.getString("gov_id"));
	            String isApproved = rs.getString("is_approved");
	            farmer.setIsApproved(isApproved != null ? isApproved : "pending");
	            farmers.add(farmer);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        try {
	            if (rs != null) rs.close();
	            if (ps != null) ps.close();
	            if (con != null) con.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	    return farmers;
	}
	
	public boolean approveFarmer(int fid, int adminId) {
	    try {
	        Connection con = DBConnection.getConnection();
	        String sql = "UPDATE unapproved_farmer SET is_approved = 'approved' WHERE fid = ? AND is_approved = 'pending'";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, fid);
	        int result = ps.executeUpdate();
	        return result > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return false;
	}
	
	public boolean rejectFarmer(int fid) {
	    try {
	        Connection con = DBConnection.getConnection();
	        String sql = "UPDATE unapproved_farmer SET is_approved = 'rejected' WHERE fid = ?";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, fid);
	        int result = ps.executeUpdate();
	        return result > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return false;
	}
	
	// Order management methods moved from AdminOrdersDAO
	public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        
        try {
            Connection con = DBConnection.getConnection();
            if (con == null) {
                System.out.println("Database connection failed in getAllOrders");
                return orders;
            }
            
            System.out.println("Fetching all orders for admin");
            
            // Get main order details with customer information
            String orderSql = "SELECT o.oid, o.cid, o.order_date, o.delivery_status, o.payment_mode, o.total_amount, " +
                            "c.username as customer_username, c.cname as customer_name " +
                            "FROM orders o " +
                            "JOIN customer c ON o.cid = c.cid " +
                            "ORDER BY o.order_date DESC";
            
            System.out.println("SQL Query: " + orderSql);
            
            PreparedStatement orderPs = con.prepareStatement(orderSql);
            ResultSet orderRs = orderPs.executeQuery();
            
            int orderCount = 0;
            while (orderRs.next()) {
                orderCount++;
                Order order = new Order();
                order.setOrderId(orderRs.getInt("oid"));
                order.setCustomerId(orderRs.getInt("cid"));
                order.setOrderDate(orderRs.getDate("order_date"));
                order.setDeliveryStatus(orderRs.getString("delivery_status"));
                order.setPaymentMode(orderRs.getString("payment_mode"));
                order.setTotalAmount(orderRs.getDouble("total_amount"));
                
                // Set customer name from the result set
                order.setCustomerName(orderRs.getString("customer_name"));
                
                System.out.println("Found order: " + order.getOrderId() + " for customer: " + orderRs.getString("customer_username"));
                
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
            System.out.println("SQL Exception in getAllOrders: " + e.getMessage());
            e.printStackTrace();
        }
        
        return orders;
    }

    /**
     * Returns orders filtered by one or more delivery statuses.
     * If the provided list is null or empty, returns an empty list.
     */
    public List<Order> getOrdersByStatuses(List<String> statuses) {
        List<Order> orders = new ArrayList<>();
        if (statuses == null || statuses.isEmpty()) {
            return orders;
        }
        try {
            Connection con = DBConnection.getConnection();
            if (con == null) {
                System.out.println("Database connection failed in getOrdersByStatuses");
                return orders;
            }

            StringBuilder placeholders = new StringBuilder();
            for (int i = 0; i < statuses.size(); i++) {
                if (i > 0) placeholders.append(",");
                placeholders.append("?");
            }

            String orderSql = "SELECT o.oid, o.cid, o.order_date, o.delivery_status, o.payment_mode, o.total_amount, " +
                    "c.username as customer_username, c.cname as customer_name " +
                    "FROM orders o " +
                    "JOIN customer c ON o.cid = c.cid " +
                    "WHERE o.delivery_status IN (" + placeholders + ") " +
                    "ORDER BY o.order_date DESC";

            PreparedStatement orderPs = con.prepareStatement(orderSql);
            for (int i = 0; i < statuses.size(); i++) {
                orderPs.setString(i + 1, statuses.get(i));
            }

            ResultSet orderRs = orderPs.executeQuery();
            while (orderRs.next()) {
                Order order = new Order();
                order.setOrderId(orderRs.getInt("oid"));
                order.setCustomerId(orderRs.getInt("cid"));
                order.setOrderDate(orderRs.getDate("order_date"));
                order.setDeliveryStatus(orderRs.getString("delivery_status"));
                order.setPaymentMode(orderRs.getString("payment_mode"));
                order.setTotalAmount(orderRs.getDouble("total_amount"));
                order.setCustomerName(orderRs.getString("customer_name"));

                List<OrderItem> items = getOrderItems(orderRs.getInt("oid"), con);
                order.setOrderItems(items);
                orders.add(order);
            }

            orderRs.close();
            orderPs.close();
            con.close();
        } catch (SQLException e) {
            System.out.println("SQL Exception in getOrdersByStatuses: " + e.getMessage());
            e.printStackTrace();
        }
        return orders;
    }
    
    private List<OrderItem> getOrderItems(int orderId, Connection con) throws SQLException {
        List<OrderItem> items = new ArrayList<>();
        
        String itemSql = "SELECT oi.oid, oi.pid, oi.quantity, oi.price_per_unit, oi.total_price, " +
                        "p.prod_name " +
                        "FROM order_item oi " +
                        "JOIN product p ON oi.pid = p.pid " +
                        "WHERE oi.oid = ?";
        
        PreparedStatement itemPs = con.prepareStatement(itemSql);
        itemPs.setInt(1, orderId);
        ResultSet itemRs = itemPs.executeQuery();
        
        while (itemRs.next()) {
            OrderItem item = new OrderItem();
            // Note: order_item table doesn't have oiid column, so we'll set a default value
            item.setOrderItemId(0); // Set to 0 since oiid doesn't exist
            item.setOrderId(itemRs.getInt("oid"));
            item.setProductId(itemRs.getInt("pid"));
            item.setQuantity(itemRs.getInt("quantity"));
            item.setPricePerUnit(itemRs.getDouble("price_per_unit"));
            item.setTotalPrice(itemRs.getDouble("total_price"));
            item.setProductName(itemRs.getString("prod_name"));
            
            items.add(item);
        }
        
        itemRs.close();
        itemPs.close();
        
        return items;
    }
    
    public boolean updateDeliveryStatus(int orderId, String newStatus) {
        boolean success = false;
        
        try {
            Connection con = DBConnection.getConnection();
            if (con == null) {
                System.out.println("Database connection failed in updateDeliveryStatus");
                return false;
            }
            
            System.out.println("Updating order " + orderId + " status to: " + newStatus);
            
            // Only allow status transitions from 'pending' to a terminal state
            String updateSql = "UPDATE orders SET delivery_status = ? WHERE oid = ? AND delivery_status = 'pending'";
            PreparedStatement ps = con.prepareStatement(updateSql);
            ps.setString(1, newStatus);
            ps.setInt(2, orderId);
            
            int rowsAffected = ps.executeUpdate();
            success = rowsAffected > 0;
            
            System.out.println("Status update " + (success ? "successful" : "failed") + " for order " + orderId);
            
            ps.close();
            con.close();
            
        } catch (SQLException e) {
            System.out.println("SQL Exception in updateDeliveryStatus: " + e.getMessage());
            e.printStackTrace();
        }
        
        return success;
    }
}

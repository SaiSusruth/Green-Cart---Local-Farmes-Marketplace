package com.GreenCart.Utilities;

public class ImageUtils {
    
    /**
     * Converts a product name to a valid image filename
     * @param productName The original product name
     * @return The normalized image filename
     */
    public static String getImageFileName(String productName) {
        if (productName == null || productName.trim().isEmpty()) {
            return "default.jpg";
        }
        
        // Convert to lowercase and trim
        String normalized = productName.toLowerCase().trim();
        
        // Replace spaces with underscores
        normalized = normalized.replace(" ", "_");
        
        // Remove special characters
        normalized = normalized.replace("'", "");
        normalized = normalized.replace("-", "_");
        normalized = normalized.replace(",", "");
        normalized = normalized.replace(".", "");
        normalized = normalized.replace("(", "");
        normalized = normalized.replace(")", "");
        normalized = normalized.replace("[", "");
        normalized = normalized.replace("]", "");
        normalized = normalized.replace("{", "");
        normalized = normalized.replace("}", "");
        normalized = normalized.replace("&", "and");
        normalized = normalized.replace("@", "");
        normalized = normalized.replace("#", "");
        normalized = normalized.replace("$", "");
        normalized = normalized.replace("%", "");
        normalized = normalized.replace("^", "");
        normalized = normalized.replace("*", "");
        normalized = normalized.replace("+", "");
        normalized = normalized.replace("=", "");
        normalized = normalized.replace("|", "");
        normalized = normalized.replace("\\", "");
        normalized = normalized.replace("/", "");
        normalized = normalized.replace("?", "");
        normalized = normalized.replace("!", "");
        normalized = normalized.replace(";", "");
        normalized = normalized.replace(":", "");
        normalized = normalized.replace("\"", "");
        normalized = normalized.replace("`", "");
        normalized = normalized.replace("~", "");
        
        // Remove multiple consecutive underscores
        normalized = normalized.replaceAll("_+", "_");
        
        // Remove leading/trailing underscores
        normalized = normalized.replaceAll("^_+|_+$", "");
        
        // Add .jpg extension if not present
        if (!normalized.endsWith(".jpg") && !normalized.endsWith(".jpeg") && !normalized.endsWith(".png")) {
            normalized += ".jpg";
        }
        
        return normalized;
    }
    
    /**
     * Gets the full image path for a product
     * @param productName The product name
     * @return The full image path
     */
    public static String getImagePath(String productName) {
        return "images/products/" + getImageFileName(productName);
    }
    
    /**
     * Checks if an image exists for a product
     * @param productName The product name
     * @return true if image exists, false otherwise
     */
    public static boolean hasImage(String productName) {
        // This would need to be implemented with actual file system check
        // For now, return false to use fallback
        return false;
    }
}

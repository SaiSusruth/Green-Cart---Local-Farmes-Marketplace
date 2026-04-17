package com.GreenCart.Utilities;

import java.util.*;

public class ProductList {
    
    // Predefined products organized by category
    private static final Map<String, List<String>> PRODUCTS_BY_CATEGORY = new HashMap<>();
    
    static {
        // Fruits
        List<String> fruits = Arrays.asList(
            "Apple", "Banana", "Orange", "Mango", "Papaya", "Pineapple", "Watermelon", 
            "Muskmelon", "Cantaloupe", "Honeydew", "Strawberry", "Blueberry", "Raspberry", 
            "Blackberry", "Cranberry", "Grape", "Peach", "Plum", "Cherry", "Apricot", 
            "Nectarine", "Kiwi", "Coconut", "Avocado", "Olive", "Lemon", "Lime", 
            "Guava", "Pomegranate", "Dragonfruit", "Lychee", "Longan", "Rambutan", 
            "Mangosteen", "Durian", "Jackfruit", "Fig", "Date", "Prune", "Raisin", 
            "Currant", "Cranberry"
        );
        PRODUCTS_BY_CATEGORY.put("Fruits", fruits);
        
        // Vegetables
        List<String> vegetables = Arrays.asList(
            "Tomato", "Potato", "Onion", "Carrot", "Cucumber", "Lettuce", "Spinach", 
            "Cabbage", "Cauliflower", "Broccoli", "Asparagus", "Celery", "Radish", 
            "Turnip", "Beetroot", "Garlic", "Ginger", "Eggplant", "Zucchini", 
            "Squash", "Pumpkin", "Corn", "Pea", "Lentil", "Chickpea", "Kidney Bean", 
            "Black Bean", "Pinto Bean", "Navy Bean", "Lima Bean", "Fava Bean", 
            "Soy Bean", "Mung Bean", "Adzuki Bean", "Cannellini Bean", "Garbanzo Bean", 
            "Split Pea", "Red Bell Pepper", "Green Bell Pepper", "Yellow Bell Pepper", 
            "Orange Bell Pepper", "Pink Bell Pepper", "Brown Mushroom", "White Mushroom", 
            "Purple Cabbage", "Orange Carrot", "Red Onion", "White Onion", "Yellow Onion", 
            "Green Onion", "Red Potato", "White Potato", "Sweet Potato", "Yam", 
            "Brinjal", "Capsicum", "Bell Pepper", "Chili", "Jalapeno", "Habanero", 
            "Serrano", "Poblano", "Anaheim Pepper"
        );
        PRODUCTS_BY_CATEGORY.put("Vegetables", vegetables);
        
        // Dairy Products
        List<String> dairyProducts = Arrays.asList(
            "Milk", "Curd", "Yogurt", "Butter", "Ghee", "Cheese", "Paneer", "Cream", 
            "Sour Cream", "Buttermilk", "Cottage Cheese", "Mozzarella", "Cheddar", 
            "Parmesan", "Feta", "Ricotta", "Cream Cheese", "Processed Cheese", 
            "Goat Cheese", "Sheep Cheese", "Buffalo Milk", "Cow Milk", "Goat Milk", 
            "Sheep Milk", "Almond Milk", "Soy Milk", "Coconut Milk", "Oat Milk", 
            "Rice Milk", "Cashew Milk", "Hemp Milk", "Flax Milk", "Quinoa Milk", 
            "Milk Powder", "Condensed Milk", "Evaporated Milk", "Skimmed Milk", 
            "Full Cream Milk", "Low Fat Milk", "Organic Milk", "A2 Milk", "Raw Milk"
        );
        PRODUCTS_BY_CATEGORY.put("Dairy Products", dairyProducts);
        
        // Pulses
        List<String> pulses = Arrays.asList(
            "Toor Dal", "Moong Dal", "Masoor Dal", "Urad Dal", "Chana Dal", "Arhar Dal", 
            "Yellow Moong", "Green Moong", "Black Urad", "White Urad", "Red Masoor", 
            "Yellow Masoor", "Split Chana", "Whole Chana", "Kabuli Chana", "Desi Chana", 
            "Rajma", "Kidney Beans", "Black Beans", "Pinto Beans", "Navy Beans", 
            "Lima Beans", "Fava Beans", "Soy Beans", "Mung Beans", "Adzuki Beans", 
            "Cannellini Beans", "Garbanzo Beans", "Split Peas", "Yellow Peas", 
            "Green Peas", "Black Eyed Peas", "Cowpeas", "Pigeon Peas", "Horse Gram", 
            "Moth Beans", "Lentils", "Red Lentils", "Green Lentils", "Yellow Lentils", 
            "Brown Lentils", "Black Lentils", "French Lentils", "Beluga Lentils"
        );
        PRODUCTS_BY_CATEGORY.put("Pulses", pulses);
        
        // Herbs and Spices
        List<String> herbsAndSpices = Arrays.asList(
            "Basil", "Thyme", "Rosemary", "Oregano", "Sage", "Mint", "Parsley", 
            "Cilantro", "Dill", "Chive", "Bay Leaf", "Cardamom", "Cinnamon", "Clove", 
            "Nutmeg", "Saffron", "Turmeric", "Cumin", "Coriander", "Fennel", 
            "Anise", "Star Anise", "Vanilla", "Black Pepper", "White Pepper", 
            "Red Pepper", "Green Pepper", "Yellow Pepper", "Orange Pepper", 
            "Pink Pepper", "Brown Sugar", "White Sugar", "Red Sugar", "Green Sugar", 
            "Yellow Sugar", "Orange Sugar", "Pink Sugar", "Brown Salt", "White Salt", 
            "Red Salt", "Green Salt", "Yellow Salt", "Orange Salt", "Pink Salt"
        );
        PRODUCTS_BY_CATEGORY.put("Herbs and Spices", herbsAndSpices);
        
        // Nuts and Seeds
        List<String> nutsAndSeeds = Arrays.asList(
            "Almond", "Walnut", "Cashew", "Pistachio", "Pecan", "Hazelnut", 
            "Macadamia", "Brazil Nut", "Pine Nut", "Sunflower Seed", "Pumpkin Seed", 
            "Sesame Seed", "Chia Seed", "Flax Seed", "Hemp Seed", "Quinoa", 
            "Amaranth", "Millet", "Sorghum", "Red Quinoa", "Green Quinoa", 
            "Yellow Quinoa", "White Quinoa", "Purple Quinoa", "Orange Quinoa", 
            "Pink Quinoa", "Brown Quinoa", "Black Quinoa"
        );
        PRODUCTS_BY_CATEGORY.put("Nuts and Seeds", nutsAndSeeds);
        
        // Grains and Legumes
        List<String> grainsAndLegumes = Arrays.asList(
            "Rice", "Wheat", "Barley", "Oats", "Rye", "Corn", "Millet", "Sorghum", 
            "Quinoa", "Amaranth", "Buckwheat", "Teff", "Spelt", "Kamut", "Farro", 
            "Freekeh", "Bulgur", "Couscous", "Polenta", "Grits", "Semolina", 
            "Red Rice", "Green Rice", "Yellow Rice", "White Rice", "Purple Rice", 
            "Orange Rice", "Pink Rice", "Brown Rice", "Black Rice", "Red Wheat", 
            "Green Wheat", "Yellow Wheat", "White Wheat", "Purple Wheat", 
            "Orange Wheat", "Pink Wheat", "Brown Wheat", "Black Wheat"
        );
        PRODUCTS_BY_CATEGORY.put("Grains and Legumes", grainsAndLegumes);
    }
    
    /**
     * Get all available categories
     */
    public static List<String> getAllCategories() {
        return new ArrayList<>(PRODUCTS_BY_CATEGORY.keySet());
    }
    
    /**
     * Get all products for a specific category
     */
    public static List<String> getProductsByCategory(String category) {
        return PRODUCTS_BY_CATEGORY.getOrDefault(category, new ArrayList<>());
    }
    
    /**
     * Get all products across all categories
     */
    public static List<String> getAllProducts() {
        List<String> allProducts = new ArrayList<>();
        for (List<String> products : PRODUCTS_BY_CATEGORY.values()) {
            allProducts.addAll(products);
        }
        Collections.sort(allProducts);
        return allProducts;
    }
    
    /**
     * Check if a product exists in the predefined list
     */
    public static boolean isValidProduct(String productName) {
        if (productName == null || productName.trim().isEmpty()) {
            return false;
        }
        
        List<String> allProducts = getAllProducts();
        
        for (String product : allProducts) {
            if (product.equals(productName)) {
                return true;
            }
        }
        return false;
    }

    public static String normalizeProductName(String productName) {
        if (productName == null || productName.trim().isEmpty()) {
            return "";
        }
        
        return productName.trim();
    }
}
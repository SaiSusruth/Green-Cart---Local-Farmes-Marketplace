# Product Images Guide

## 📁 Directory Structure
```
GreenCart/src/main/webapp/images/products/
├── README.md (this file)
├── tomato.jpg
├── potato.jpg
├── carrot.jpg
├── onion.jpg
├── apple.jpg
├── banana.jpg
└── ... (other product images)
```

## 🎯 How to Add Product Images

### 1. **Image Naming Convention**
Images should be named exactly as the product name (lowercase, spaces replaced with underscores):

| Product Name | Image Filename | Example |
|--------------|----------------|---------|
| Tomato | `tomato.jpg` | ✅ |
| Fresh Tomatoes | `fresh_tomatoes.jpg` | ✅ |
| Red Apple | `red_apple.jpg` | ✅ |
| Organic Carrots | `organic_carrots.jpg` | ✅ |

### 2. **Supported Formats**
- **Primary**: `.jpg` (recommended)
- **Alternative**: `.png`, `.jpeg`
- **Size**: Recommended 400x300 pixels or larger
- **File Size**: Keep under 500KB for fast loading

### 3. **Naming Rules**
- ✅ **Lowercase only**: `tomato.jpg` (not `Tomato.jpg`)
- ✅ **Spaces to underscores**: `red_apple.jpg` (not `red apple.jpg`)
- ✅ **Remove special characters**: `organic_carrots.jpg` (not `organic-carrots.jpg`)
- ✅ **Remove apostrophes**: `fresh_tomatoes.jpg` (not `fresh_tomato's.jpg`)

### 4. **Fallback System**
If a product image is not found, the system will automatically show:
- `images/Fresh.png` (default product image)

## 🖼️ Example Product Images

### Vegetables
```
tomato.jpg
potato.jpg
carrot.jpg
onion.jpg
beans.jpg
cauliflower.jpg
brinjal.jpg
spinach.jpg
cabbage.jpg
bottle_gourd.jpg
```

### Fruits
```
banana.jpg
mango.jpg
apple.jpg
orange.jpg
grapes.jpg
papaya.jpg
pineapple.jpg
pomegranate.jpg
guava.jpg
watermelon.jpg
```

### Dairy
```
milk.jpg
curd.jpg
paneer.jpg
butter.jpg
ghee.jpg
cheese.jpg
lassi.jpg
buttermilk.jpg
cream.jpg
yogurt.jpg
```

### Grains
```
wheat.jpg
rice.jpg
barley.jpg
corn.jpg
bajra.jpg
jowar.jpg
ragi.jpg
foxtail_millet.jpg
barnyard_millet.jpg
broken_rice.jpg
```

### Spices
```
turmeric_powder.jpg
chilli_powder.jpg
coriander_powder.jpg
cumin_seeds.jpg
mustard_seeds.jpg
black_pepper.jpg
cardamom.jpg
cloves.jpg
cinnamon.jpg
fenugreek_seeds.jpg
```

### Pulses
```
toor_dal.jpg
moong_dal.jpg
urad_dal.jpg
masoor_dal.jpg
chana_dal.jpg
rajma.jpg
green_gram.jpg
black_eyed_peas.jpg
horse_gram.jpg
kabuli_chana.jpg
```

## 🔧 Technical Details

### Image Processing in Code
The system automatically processes product names:
```java
// Example transformations
"Fresh Tomatoes" → "fresh_tomatoes.jpg"
"Red Apple" → "red_apple.jpg"
"Organic Carrots" → "organic_carrots.jpg"
"Tomato's" → "tomato.jpg"
"Red-Apple" → "red_apple.jpg"
```

### Fallback Chain
1. Try exact match: `images/products/tomato.jpg`
2. If not found: Show `images/Fresh.png`

## 📝 Quick Start

1. **Find your product name** in the database
2. **Convert to filename** using the rules above
3. **Add image** to `images/products/` directory
4. **Test** by refreshing the products page

## 🎨 Image Guidelines

### Best Practices
- **High Quality**: Use clear, well-lit photos
- **Consistent Style**: Similar lighting and background
- **Product Focus**: Main subject should be clear
- **Appropriate Size**: 400x300px minimum
- **File Format**: JPG for photos, PNG for graphics

### What to Avoid
- ❌ Blurry or low-resolution images
- ❌ Images with text overlays
- ❌ Images that are too small
- ❌ Inconsistent styling across images

## 🚀 Adding Images Step by Step

1. **Prepare your image**
   - Crop to 400x300px or larger
   - Save as JPG format
   - Keep file size under 500KB

2. **Name your file**
   - Convert product name to lowercase
   - Replace spaces with underscores
   - Remove special characters

3. **Place in directory**
   - Copy to `GreenCart/src/main/webapp/images/products/`
   - Ensure filename matches exactly

4. **Test**
   - Refresh the products page
   - Verify image displays correctly
   - Check fallback if image not found

## 🔍 Troubleshooting

### Image Not Showing?
1. Check filename matches exactly (case-sensitive)
2. Verify file is in correct directory
3. Check file format (.jpg, .png, .jpeg)
4. Ensure no special characters in filename

### Fallback Image Showing?
- Product image not found
- Check naming convention
- Verify file exists in directory
- Check file permissions

### Image Too Large/Small?
- Resize to 400x300px minimum
- Optimize file size (under 500KB)
- Use appropriate format (JPG for photos)
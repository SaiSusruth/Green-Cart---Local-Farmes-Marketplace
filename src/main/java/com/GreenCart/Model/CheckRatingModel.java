package com.GreenCart.Model;

public class CheckRatingModel {

	private int ratingId;
	private String description;
	private int rating;
	private int farmerId;

	public CheckRatingModel() {
	}

	public CheckRatingModel(int ratingId, String description, int rating, int farmerId) {
		super();
		this.ratingId = ratingId;
		this.description = description;
		this.rating = rating;
		this.farmerId = farmerId;
	}

	public int getRatingId() {
		return ratingId;
	}

	public void setRatingId(int ratingId) {
		this.ratingId = ratingId;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public int getRating() {
		return rating;
	}

	public void setRating(int rating) {
		this.rating = rating;
	}

	public int getFarmerId() {
		return farmerId;
	}

	public void setFarmerId(int farmerId) {
		this.farmerId = farmerId;
	}

	@Override
	public String toString() {
		return "CheckRatingModel [ratingId=" + ratingId + ", description=" + description + ", rating=" + rating
				+ ", farmerId=" + farmerId + "]";
	}

}
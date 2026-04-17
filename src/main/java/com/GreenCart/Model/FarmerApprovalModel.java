package com.GreenCart.Model;

public class FarmerApprovalModel {

    private int fid;
    private String name;
    private String mobileNo;
    private String email;
    private String dob;
    private String govId;
    private String username;
    private String password;
    private String isApproved;

    public FarmerApprovalModel() {
    	
    }

    public FarmerApprovalModel(int fid, String name, String mobileNo, String email, String dob, String govId,
                               String username, String password, String isApproved) {
        this.fid = fid;
        this.name = name;
        this.mobileNo = mobileNo;
        this.email = email;
        this.dob = dob;
        this.govId = govId;
        this.username = username;
        this.password = password;
        this.isApproved = isApproved;
    }

    public int getFid() {
        return fid;
    }

    public void setFid(int fid) {
        this.fid = fid;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getMobileNo() {
        return mobileNo;
    }

    public void setMobileNo(String mobileNo) {
        this.mobileNo = mobileNo;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getDob() {
        return dob;
    }

    public void setDob(String dob) {
        this.dob = dob;
    }

    public String getGovId() {
        return govId;
    }

    public void setGovId(String govId) {
        this.govId = govId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getIsApproved() {
        return isApproved;
    }

    public void setIsApproved(String isApproved) {
        this.isApproved = isApproved;
    }

    @Override
    public String toString() {
        return "fid=" + fid + ", name=" + name + ", mobileNo=" + mobileNo +
                ", email=" + email + ", dob=" + dob + ", govId=" + govId + ", username=" + username +
                ", isApproved=" + isApproved;
    }
}

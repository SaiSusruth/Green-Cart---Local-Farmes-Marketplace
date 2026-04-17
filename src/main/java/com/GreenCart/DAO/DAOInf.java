package com.GreenCart.DAO;

import java.util.List;

import com.GreenCart.Model.FarmerApprovalModel;

public interface DAOInf {
	
	public List<FarmerApprovalModel> getUnapprovedFarmers(FarmerApprovalModel fam);

}

function sq_AddFunctionName(CQI9u5OHgEPZ)
{
	CQI9u5OHgEPZ.sq_AddFunctionName("onStart", "onStart_appendage_GraceOfDevinetar")
}


function onStart_appendage_GraceOfDevinetar(CQ7NfxQot)
{
	if(!CQ7NfxQot) return;
	if(!CQ7NfxQot.getParent())
	{
		CQ7NfxQot.setValid(false);
		return;
	}
	local CQrGSyhg4nJ = CQ7NfxQot.getParent();
	
	local CQCEYFNM = CQrGSyhg4nJ.getVar("GraceOfDevine").get_vector(1);
	
	local CQcwA3PDAM = CQ7NfxQot.sq_getChangeStatus("GraceOfDevinetar");
	if(!CQcwA3PDAM)
	{
		CQcwA3PDAM = CQ7NfxQot.sq_AddChangeStatus("GraceOfDevinetar",CQrGSyhg4nJ, CQrGSyhg4nJ, 0, 24, false, -CQCEYFNM );
	}
	else if(CQcwA3PDAM)
	{
		CQcwA3PDAM.clearParameter();
		CQcwA3PDAM.addParameter(24, false, -CQCEYFNM.tofloat());
	}
}


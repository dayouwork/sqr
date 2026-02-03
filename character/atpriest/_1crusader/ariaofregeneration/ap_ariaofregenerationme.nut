function sq_AddFunctionName(CQ5Iz9CrAkaI)
{
	CQ5Iz9CrAkaI.sq_AddFunctionName("proc", "proc_appendage_AriaOfRegenerationMe")
	CQ5Iz9CrAkaI.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_AriaOfRegenerationMe")
}

function proc_appendage_AriaOfRegenerationMe(CQwWZvs7T)
{
	if(!CQwWZvs7T)	return;
	local CQZvQokZoJD = CQwWZvs7T.getParent();
	if(!CQZvQokZoJD)
	{
		CQwWZvs7T.setValid(false);
		return;
	}
	
	if(CQZvQokZoJD.getState() != STATE_ARIAOFREGENERATION)
		CQwWZvs7T.setValid(false);
	return;
}

function getImmuneTypeDamageRate_appendage_AriaOfRegenerationMe(CQzg4K1s, CQO3E6STwi, CQ8L4cW4HMQM)
{
	if (!CQzg4K1s)
		return CQO3E6STwi;
	if(!CQzg4K1s.getParent())
	{
		CQzg4K1s.setValid(false);
		return;
	}
	
	local CQWOEylJY = CQzg4K1s.getVar("DeRate").getInt(0);
	CQWOEylJY = CQWOEylJY > 99 ? 99:CQWOEylJY;
	
	return CQO3E6STwi - CQWOEylJY;
}

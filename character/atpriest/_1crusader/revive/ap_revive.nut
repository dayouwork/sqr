function sq_AddFunctionName(CQjpUUy7M1h)
{
	CQjpUUy7M1h.sq_AddFunctionName("onSetHp", "onSetHp_appendage_Revive")
	CQjpUUy7M1h.sq_AddFunctionName("proc", "proc_appendage_Revive")
	CQjpUUy7M1h.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Revive")
	CQjpUUy7M1h.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Revive")
}

function onVaildTimeEnd_appendage_Revive(CQEQ1axZ)
{
	if(!CQEQ1axZ) return;
	local CQ4zUZ5wsD = CQEQ1axZ.getParent();
	local CQQdM9HTgNZS = CQEQ1axZ.getSource();
	if(!CQQdM9HTgNZS || !CQ4zUZ5wsD) {
		CQEQ1axZ.setValid(false);
		return;
	}
	
	

}

function drawAppend_appendage_Revive(CQLMubu4t, CQlHfodaZA2, CQIaSKXm, CQ7eY7ahSx, CQrcCcUHlOOj)
{
	if(!CQLMubu4t) return;
	local CQCfruRip = CQLMubu4t.getParent();
	if(!CQCfruRip) {
		CQLMubu4t.setValid(false);
		return;
	}

	local CQc1CGVgNQH = sq_GetCurrentAnimation(CQCfruRip);
	if(!CQc1CGVgNQH) 
	{
		CQLMubu4t.setValid(false);
		return;
	}

}

function proc_appendage_Revive(CQAJr4rM)
{
	if(!CQAJr4rM) return;
	local CQds7zTSH4 = CQAJr4rM.getParent();
	local CQds7zTSH4 = sq_GetCNRDObjectToSQRCharacter(CQds7zTSH4);
	local CQNYTDDdI = CQAJr4rM.getSource();
	CQNYTDDdI = sq_GetCNRDObjectToSQRCharacter(CQNYTDDdI);
	if(!CQds7zTSH4 || !CQNYTDDdI)
	{
		CQAJr4rM.setValid(false);
		return;
	}
	local CQbRK2WC31p = "character/atpriest/_1crusader/revive/ap_revivewait.nut";
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQds7zTSH4, CQbRK2WC31p))		
		CQds7zTSH4.sendSetMpPacket(1);
	
	return;
}


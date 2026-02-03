
function sq_AddFunctionName(CQ8lok8HN)
{
	CQ8lok8HN.sq_AddFunctionName("drawAppend", "drawAppend_appendage_TalismanOfOppression")
	CQ8lok8HN.sq_AddFunctionName("proc", "proc_appendage_TalismanOfOppression")
	CQ8lok8HN.sq_AddFunctionName("onStart", "onStart_appendage_TalismanOfOppression")
	CQ8lok8HN.sq_AddFunctionName("onEnd", "onEnd_appendage_TalismanOfOppression")
	CQ8lok8HN.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_TalismanOfOppression")
}

function onVaildTimeEnd_appendage_TalismanOfOppression(CQW8geLoxGW)
{
	if(!CQW8geLoxGW) return;

	local CQV9FCph = CQW8geLoxGW.getParent();
	local CQYNvdbMRu = CQW8geLoxGW.getSource();

	if(!CQYNvdbMRu || !CQV9FCph) {
		CQW8geLoxGW.setValid(false);
		return;
	}

}

function onStart_appendage_TalismanOfOppression(CQSGBnNDWDhK)
{
	if(!CQSGBnNDWDhK)	return;
	local CQfEtpPbL = CQSGBnNDWDhK.getParent();
	appendage_onStart_TalismanOfOppression(CQSGBnNDWDhK);
	return;
}

function appendage_onStart_TalismanOfOppression(CQuwBLwfnWc)
{
	
}

function proc_appendage_TalismanOfOppression(CQMxt8jV)
{
	if(!CQMxt8jV)	return;
	local CQnf8YMtT8 = CQMxt8jV.getParent();
	if(!CQnf8YMtT8)
	{
		CQMxt8jV.setValid(false);
		return;
	}
	
	local CQp1OiAcoe29 = CQMxt8jV.getVar("info").get_vector(0);
	local CQ3JzJxCVLu = CQMxt8jV.getVar("info").get_vector(1);
	
	if(CQMxt8jV.getVar("ani").get_obj_vector_size() == 0)
	{
		local CQqsZ55O = "character/priest/effect/animation/attalismanofoppression/attalismanofoppression_hold_talisman.ani";
		local CQKrQxHeGQ = sq_AddDrawOnlyAniFromParent(CQnf8YMtT8, CQqsZ55O, 0, 1, CQ3JzJxCVLu);
		sq_moveWithParent(CQnf8YMtT8, CQKrQxHeGQ);
		CQMxt8jV.getVar("ani").push_obj_vector(CQKrQxHeGQ);
	}
	return;
}

function onEnd_appendage_TalismanOfOppression(CQTY4yu6dJTS)
{
	if(!CQTY4yu6dJTS)	return;
	destroyObjectByVar(CQTY4yu6dJTS, "ani");
	local CQsRQFYLs = CQTY4yu6dJTS.getParent();
	CQsRQFYLs = sq_GetCNRDObjectToActiveObject(CQsRQFYLs);
	if(!CQsRQFYLs) return;
	local CQ62437a2ob = CQTY4yu6dJTS.getSource();
	CQ62437a2ob = sq_GetCNRDObjectToActiveObject(CQ62437a2ob);
	if(!CQ62437a2ob) return;
	if(CQ62437a2ob.getVar("TalismanOfOppressiondamager").is_obj_vector(CQsRQFYLs))
		CQ62437a2ob.getVar("TalismanOfOppressiondamager").remove_obj_vector(CQsRQFYLs);
	
	return;
}

function drawAppend_appendage_TalismanOfOppression(CQeKETsT, CQXIhrm3ZR, CQxWGSRHjy53, CQPvnMVmS, CQ9bMjIg7dR)
{
	if(!CQeKETsT) return;
	local CQthuwqM = CQeKETsT.getParent();
	if(!CQthuwqM)
	{
		CQeKETsT.setValid(false);
		return;
	}
	
	return;
}

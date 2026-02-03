
function sq_AddFunctionName(CQ7r4d4n)
{
	CQ7r4d4n.sq_AddFunctionName("proc", "proc_appendage_EnchantPartisan")
	CQ7r4d4n.sq_AddFunctionName("onStart", "onStart_appendage_EnchantPartisan")
	CQ7r4d4n.sq_AddFunctionName("onEnd", "onEnd_appendage_EnchantPartisan")
}

function proc_appendage_EnchantPartisan(CQrYpnG1O7)
{
	if(!CQrYpnG1O7)	return;
	local CQCR3Eb = CQrYpnG1O7.getParent();
	if(!CQCR3Eb)
	{
		CQrYpnG1O7.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_EnchantPartisan(CQc2pL9yu)
{
	if(!CQc2pL9yu)	return;
	local CQAKh8ZfC5K = CQc2pL9yu.getParent();
	
	return;
}

function onEnd_appendage_EnchantPartisan(CQdIGvEB)
{
	if(!CQdIGvEB)	return;
	
	local CQyWbinPFJ = CQdIGvEB.getParent();
	CQyWbinPFJ = sq_GetCNRDObjectToActiveObject(CQyWbinPFJ);
	if(!CQyWbinPFJ) return;
	
	return;
}


function sq_AddFunctionName(CQM8s4jL9)
{
	CQM8s4jL9.sq_AddFunctionName("drawAppend", "drawAppend_appendage_CruxOfVictoria")
	CQM8s4jL9.sq_AddFunctionName("proc", "proc_appendage_CruxOfVictoria")
	CQM8s4jL9.sq_AddFunctionName("onStart", "onStart_appendage_CruxOfVictoria")
	CQM8s4jL9.sq_AddFunctionName("onEnd", "onEnd_appendage_CruxOfVictoria")
	CQM8s4jL9.sq_AddFunctionName("isEnd", "isEnd_appendage_CruxOfVictoria")
}

function proc_appendage_CruxOfVictoria(CQnBTlMaw7W)
{
	if(!CQnBTlMaw7W)	return;
	local CQGFKWAk = CQnBTlMaw7W.getParent();
    local CQhGqDe3cs = CQnBTlMaw7W.getSource();
    if(!CQhGqDe3cs || !CQGFKWAk) return;
    
	return;
}

function appendage_onStart_CruxOfVictoria(CQpa21kHs4ht)
{
	local CQ3eokJU2 = CQpa21kHs4ht.getParent();
    local CQqc2eigtEc = CQpa21kHs4ht.getSource();
    if(!CQqc2eigtEc || !CQ3eokJU2) return;
	CQpa21kHs4ht.sq_DeleteEffectBack();
	CQpa21kHs4ht.sq_AddEffectBack("character/priest/effect/animation/atcruxofvictoria/buffeffect/backbuffeff.ani");
	
}

function onStart_appendage_CruxOfVictoria(CQKfoPYM)
{
	if(!CQKfoPYM)	return;
	local CQT1gN7ujn = CQKfoPYM.getParent();
	appendage_onStart_CruxOfVictoria(CQKfoPYM);
	return;
}

function onEnd_appendage_CruxOfVictoria(CQsJDgKvSF22)
{
	if(!CQsJDgKvSF22)	return;
	
	local CQ6svqoN7 = CQsJDgKvSF22.getParent();
	CQ6svqoN7 = sq_GetCNRDObjectToActiveObject(CQ6svqoN7);
	if(!CQ6svqoN7) return;
	
	return;
}

function isEnd_appendage_CruxOfVictoria(CQerBIRSpv9)
{
	if(!CQerBIRSpv9) return false;
	local CQXYtCVW = CQerBIRSpv9.getTimer().Get();
	return false;
}

function drawAppend_appendage_CruxOfVictoria(CQxR8fI9x9, CQP2WUqCJcHx, CQ9K8EhIf, CQtIOZNzr7V, CQBWz8t6)
{
	if(!CQxR8fI9x9) return;
	local CQRbLvzKbs5A = CQxR8fI9x9.getParent();
	if(!CQRbLvzKbs5A)
	{
		CQxR8fI9x9.setValid(false);
		return;
	}
	
	return;
}

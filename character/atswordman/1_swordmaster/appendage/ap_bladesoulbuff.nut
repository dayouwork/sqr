
function sq_AddFunctionName(CQVsY8qgglg3CO)
{
	CQVsY8qgglg3CO.sq_AddFunctionName("onStart", "onStart_appendage_BladeSoulBuff")
	CQVsY8qgglg3CO.sq_AddFunctionName("onEnd", "onEnd_appendage_BladeSoulBuff")
	CQVsY8qgglg3CO.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BladeSoulBuff")
}

function onVaildTimeEnd_appendage_BladeSoulBuff(CQYrCvgGtaS)
{
	if(!CQYrCvgGtaS) return;
	local CQSWroBuLKxAV = CQYrCvgGtaS.getParent();
	if(!CQSWroBuLKxAV) {
		CQYrCvgGtaS.setValid(false);
		return;
	}
	sq_AddDrawOnlyAniFromParent(CQSWroBuLKxAV, "character/swordman/effect/animation/atbladesoul/cooleffect_bs_cooleffect_back.ani", 0 ,0 , 0);
	
}

function onEnd_appendage_BladeSoulBuff(CQfv7JWRnj)
{
	if(!CQfv7JWRnj)	return;
	destroyObjectByVar(CQfv7JWRnj, "pool");
	
	return;
}

function onStart_appendage_BladeSoulBuff(CQugI6lNApqQ)
{
	if(!CQugI6lNApqQ)	return;
	local CQM37c3A611xLs = CQugI6lNApqQ.getParent();
	
	return;
}

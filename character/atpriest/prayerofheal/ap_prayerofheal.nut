
function sq_AddFunctionName(CQfNXYzhT6)
{
	CQfNXYzhT6.sq_AddFunctionName("drawAppend", "drawAppend_appendage_PrayerOfHeal")
	CQfNXYzhT6.sq_AddFunctionName("proc", "proc_appendage_PrayerOfHeal")
	CQfNXYzhT6.sq_AddFunctionName("onStart", "onStart_appendage_PrayerOfHeal")
	CQfNXYzhT6.sq_AddFunctionName("onEnd", "onEnd_appendage_PrayerOfHeal")
	CQfNXYzhT6.sq_AddFunctionName("isEnd", "isEnd_appendage_PrayerOfHeal")
}

function proc_appendage_PrayerOfHeal(CQuGwu41olgb)
{
	if(!CQuGwu41olgb)	return;
	local CQME5Hpo9 = CQuGwu41olgb.getParent();
	if(!CQME5Hpo9)
	{
		CQuGwu41olgb.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_PrayerOfHeal(CQnwa5bbw3c)
{
	CQnwa5bbw3c.sq_AddEffectFront("character/swordman/effect/animation/atprayerofheal/heal_00.ani");
}

function onStart_appendage_PrayerOfHeal(CQGekz9f)
{
	if(!CQGekz9f)	return;
	local CQhcEtZDYp = CQGekz9f.getParent();
	appendage_onStart_PrayerOfHeal(CQGekz9f);
	return;
}

function onEnd_appendage_PrayerOfHeal(CQpfjFats12K)
{
	if(!CQpfjFats12K)	return;
	CQpfjFats12K.sq_DeleteEffectFront();
	
	local CQ31H2Ucg = CQpfjFats12K.getParent();
	CQ31H2Ucg = sq_GetCNRDObjectToActiveObject(CQ31H2Ucg);
	if(!CQ31H2Ucg) return;
	
	return;
}

function isEnd_appendage_PrayerOfHeal(CQqJUTMVtD9)
{
	if(!CQqJUTMVtD9) return false;
	local CQKs1eAO = CQqJUTMVtD9.getTimer().Get();
	return false;
}

function drawAppend_appendage_PrayerOfHeal(CQTWuAeeUY, CQsvfMk7SPHd, CQXgSh1Z7Vb, CQx3fQSw, CQPLSOcTNI)
{
	if(!CQTWuAeeUY) return;
	local CQ9OcV64e65u = CQTWuAeeUY.getParent();
	if(!CQ9OcV64e65u)
	{
		CQTWuAeeUY.setValid(false);
		return;
	}
	
	return;
}

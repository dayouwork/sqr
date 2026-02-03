
function sq_AddFunctionName(CQHTtsC8)
{
	CQHTtsC8.sq_AddFunctionName("proc", "proc_appendage_HolyLight")
	CQHTtsC8.sq_AddFunctionName("onStart", "onStart_appendage_HolyLight")
	CQHTtsC8.sq_AddFunctionName("onEnd", "onEnd_appendage_HolyLight")
	CQHTtsC8.sq_AddFunctionName("onStartMap", "onStartMap_appendage_HolyLight")
	CQHTtsC8.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_HolyLight")
	CQHTtsC8.sq_AddFunctionName("onDamageParent", "onDamageParent_appendage_HolyLight")
	CQHTtsC8.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_HolyLight")
	
}

function onVaildTimeEnd_appendage_HolyLight(CQj79CsPCm)
{
	if(!CQj79CsPCm) return;

	local CQEBOdmrTG4r = CQj79CsPCm.getParent();
	local CQ4FznRlF = CQj79CsPCm.getSource();

	if(!CQ4FznRlF || !CQEBOdmrTG4r) {
		CQj79CsPCm.setValid(false);
		return;
	}
	
	local CQQpZpSZ9bR = CQj79CsPCm.getVar("passiveobject").getInt(0);
	local CQLEwLrs = sq_GetObject(CQEBOdmrTG4r, 61440, CQQpZpSZ9bR);
	CQLEwLrs = sq_GetCNRDObjectToCollisionObject(CQLEwLrs);
	if(CQLEwLrs.isMyControlObject())
        CQLEwLrs.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
}

function proc_appendage_HolyLight(CQlw58TQ1d)
{
	if(!CQlw58TQ1d)	return;
	local CQIxQY24YWLN = CQlw58TQ1d.getParent();
	if(!CQIxQY24YWLN)
	{
		CQlw58TQ1d.setValid(false);
		return;
	}
	
	local CQ7d4iDJL = CQlw58TQ1d.getAppendageInfo().getValidTime();
	local CQrMEJWph8M = CQlw58TQ1d.getTimer().Get();
	if(CQrMEJWph8M > CQ7d4iDJL - 1050 && !CQlw58TQ1d.getVar("Ani").getBool(0))
	{
		CQlw58TQ1d.getVar("Ani").setBool(0, true);
		local CQCHj58h = "character/priest/effect/animation/atholylight/barrier/barrierloop_omen.ani";
		local CQdaHxL15L = sq_AddDrawOnlyAniFromParent(CQIxQY24YWLN, CQCHj58h, 0 ,0 ,60);
		sq_moveWithParent(CQIxQY24YWLN, CQdaHxL15L);	
		destroyObjectByVar(CQlw58TQ1d, "exAni");
		CQlw58TQ1d.getVar("exAni").push_obj_vector(CQdaHxL15L);
		return;
	}
	return;
}

function onEnd_appendage_HolyLight(CQyentpFU)
{
	if(!CQyentpFU)	return;
	destroyObjectByVar(CQyentpFU, "exAni");
	local CQNcMFbbSQj = CQyentpFU.getParent();
	CQNcMFbbSQj = sq_GetCNRDObjectToActiveObject(CQNcMFbbSQj);
	if(!CQNcMFbbSQj) return;
	
	return;
}

function onDamageParent_appendage_HolyLight(CQbfu39f ,CQF1MTZDph, CQgJyrQtdmCI, CQoIdShce)
{
	if (!CQbfu39f) return;

	local CQ1WAMNVJR = CQbfu39f.getParent();
	CQ1WAMNVJR = sq_GetCNRDObjectToCharacter(CQ1WAMNVJR);
	
	if (!CQ1WAMNVJR)
	{
		CQbfu39f.setValid(false);
		return;
	}

	if (CQoIdShce || !CQF1MTZDph) return;
	local CQUvcjPPvyiq = "character/priest/effect/animation/atholylight/barrier/hiteffect.ani";
	CreatePooledObjectAni_ATPriest(CQ1WAMNVJR,CQUvcjPPvyiq, 2, CQ1WAMNVJR.getXPos(), CQ1WAMNVJR.getYPos(), CQ1WAMNVJR.getZPos() + 62,
	CQF1MTZDph.getXPos() > CQ1WAMNVJR.getXPos() ? 1:0, true, 1.0, 1.0, false);
}

function appendage_onStart_HolyLight(CQHgCweeO)
{
	
}

function onStart_appendage_HolyLight(CQj3eOk74dP)
{
	if(!CQj3eOk74dP)	return;
	local CQEL6BHZ = CQj3eOk74dP.getParent();
	if(!CQEL6BHZ)
	{
		CQj3eOk74dP.setValid(false);
		return;
	}
	appendage_onStart_HolyLight(CQj3eOk74dP);
	return;
}

function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_icewavehold")
	appendage.sq_AddFunctionName("proc", "proc_appendage_icewavehold")
	appendage.sq_AddFunctionName("prepareDraw", "prepareDraw_appendage_icewavehold")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_icewavehold")
}

function onStart_appendage_icewavehold(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
	if(!obj) return;
	sq_SetCustomDamageType(obj, true, 1);
	sq_SetGrabable(obj, false);
	if (sq_IsValidActiveStatus(obj, ACTIVESTATUS_STUN))
	{
		obj.setEnableChangeState(false);
		sq_IsSetActiveStatus(obj, ACTIVESTATUS_STUN, 0.0);
		obj.setEnableChangeState(true);
	}
}

function proc_appendage_icewavehold(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local sourceObj = appendage.sq_GetSourceChrTarget();
	if(!parentObj)
	{
		appendage.setValid(false);
		return;
	}
	if (parentObj.isMyControlObject())
	{
		local pIntVec = sq_GetGlobalIntVector();
		sq_IntVectorClear(pIntVec);
		sq_IntVectorPush(pIntVec, Z_ACCEL_TYPE_CONST);
		parentObj.addSetStatePacket(STATE_HOLD, pIntVec, STATE_PRIORITY_FORCE, false, "");
		parentObj.flushSetStatePacket();
	}
}

function prepareDraw_appendage_icewavehold(appendage)
{
	if(!appendage) return;
	if(!appendage.isValid()) return;
	local obj = appendage.getParent();
	local pAni = sq_GetCurrentAnimation(obj);
	local effectType = GRAPHICEFFECT_LINEARDODGE;
	local rgb = sq_RGB(0, 75, 255);
	local alpha = sq_ALPHA(220);
	if(obj && pAni)
		pAni.setEffectLayer(true, effectType, true, rgb, alpha, true, false);
}

function onEnd_appendage_icewavehold(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
	local sourceObj = appendage.sq_GetSourceChrTarget();
	sq_SetCustomDamageType(obj, false, 0);
	sq_SetGrabable(obj, true);
	if(obj.isMyControlObject())
	{
		local pIntVec = sq_GetGlobalIntVector();
		sq_IntVectorClear(pIntVec);
		sq_IntVectorPush(pIntVec, obj.getDirection());
		sq_IntVectorPush(pIntVec, 0);
		sq_IntVectorPush(pIntVec, 0);
		sq_IntVectorPush(pIntVec, 50);
		sq_IntVectorPush(pIntVec, 50);
		obj.addSetStatePacket(STATE_DOWN, pIntVec, STATE_PRIORITY_FORCE, false, "");
		obj.flushSetStatePacket();
	}
}
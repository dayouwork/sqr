
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_holdandgo_robot")
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_holdandgo_robot")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_holdandgo_robot")
}

function onStart_appendage_holdandgo_robot(appendage)
{
	if(!appendage)
	{
		return;
	}
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	parentObj.getVar("pause").setBool(0, false);
}

function proc_appendage_holdandgo_robot(appendage) 
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	sourceObj = sq_GetCNRDObjectToSQRCharacter(sourceObj);
	local skill = sq_GetSkill(sourceObj, HOLDANDGO);
	local state = sourceObj.sq_GetState();
	local substate = sourceObj.getVar("substate").get_vector(0);
	local index = sourceObj.getThrowIndex();
	local throwState = sourceObj.getThrowState();
	local pIntVec = sq_GetGlobalIntVector();
	if(parentObj.getVar("yinbao").getBool(0) == true)
	{
		appendage.setValid(false);
		sq_SetCustomDamageType(parentObj, false, 0);
		parentObj.addSetStatePacket(STATE_STAND, null, STATE_PRIORITY_FORCE, false, "");
		parentObj.flushSetStatePacket();
		parentObj.getVar("yinbao").setBool(1, true);
		return;
	}
	if(parentObj.getZPos() <= 0 && state == 13 && index == 50 && substate == 0)
	{
		parentObj.getVar("yinbao").setBool(0, true);
	}
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
	}
	if(skill.isSealActiveFunction() == true && parentObj.getVar("pause").getBool(0) == true)
	{
		sq_SetCustomDamageType(parentObj, false, 0);
		parentObj.addSetStatePacket(STATE_STAND, null, STATE_PRIORITY_FORCE, false, "");
		parentObj.flushSetStatePacket();
		parentObj.getVar("pause").setBool(0, false);
		return;
	}
	if(parentObj.getZPos() <= 0 && skill.isSealActiveFunction() == false)
	{
		sq_SetCustomDamageType(parentObj, true, 2);
		sq_IntVectorClear(pIntVec);
		sq_IntVectorPush(pIntVec, Z_ACCEL_TYPE_CONST);
		parentObj.addSetStatePacket(9, pIntVec, STATE_PRIORITY_FORCE, false, "");
		parentObj.flushSetStatePacket();
		parentObj.getVar("pause").setBool(0, true);
	}
}

function onEnd_appendage_holdandgo_robot(appendage)
{
	if(!appendage)
	{
		return;
	}
}
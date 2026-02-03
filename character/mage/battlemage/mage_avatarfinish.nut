
function checkExecutableSkill_mage_avatarfinish(obj)
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(71);
	if (isUse)
	{
		obj.sq_AddSetStatePacket(160, STATE_PRIORITY_USER, false);
		return true;
	}
	return false;
}

function checkCommandEnable_mage_avatarfinish(obj)
{
	if (!obj) return false;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut") == false) return false;
	local state = obj.sq_GetState();
	if (state == STATE_STAND)
		return true;
		return true;
}

function onSetState_mage_avatarfinish(obj, state, datas, isResetTimer)
{
	if(!obj) return;
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(1)
		obj.sq_AddSetStatePacket(245, STATE_PRIORITY_IGNORE_FORCE, true)
}



function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_NewChaser")
	appendage.sq_AddFunctionName("proc", "proc_appendage_NewChaser")
	appendage.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_NewChaser")
}

function onStart_appendage_NewChaser(appendage)
{
	if(!appendage)
	{
		return;
	}
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local mage = sq_ObjectToSQRCharacter(parentObj);
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
		return;
	}
	onGetMyPassiveObject_clean(mage, 23002, 1);
	onGetMyPassiveObject_clean(mage, 23003, 1);
	onGetMyPassiveObject_clean(mage, 23004, 1);
	onGetMyPassiveObject_clean(mage, 23005, 1);
	onGetMyPassiveObject_clean(mage, 23006, 1);
	onGetMyPassiveObject_clean(mage, 23037, 1);
	appendage.getVar("trem").clear_ct_vector();
	appendage.getVar("trem").push_ct_vector();
}

function proc_appendage_NewChaser(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local mage = sq_ObjectToSQRCharacter(parentObj);
	if(!sourceObj || !parentObj)
	{
	    appendage.setValid(false);
	    return;
	}
	local currentT = appendage.getTimer().Get();
	local Skilllevel = sq_GetSkillLevel(mage, 83);
	local lifeTime = sq_GetLevelData(mage, 83, 0, Skilllevel);
	if(currentT > lifeTime && mage.getVar("chaser").get_obj_vector_size() <= 0)
		appendage.setValid(false);
	local t = parentObj.getVar("Create").get_timer_vector(0);
	if(currentT <= lifeTime)
	{
		if(mage.getVar("chaser").get_obj_vector_size() < xuanwenshengchengzuidashuliang)
		{
			onGetMyPassiveObject_clean(mage, 23037, 1);
		}
		else
		{
			onGetMyPassiveObject_clean(mage, 23037, 0);
		}
	}
}

function onAttackParent_appendage_NewChaser(appendage, realAttacker, damager, boundingBox, isStuck)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj)
	{
	    appendage.setValid(false);
	    return;
	}
	if(IschaserValid(appendage) == true)
		return;
	if(realAttacker.isObjectType(OBJECTTYPE_PASSIVE))
	{
		local colObj = sq_GetCNRDObjectToCollisionObject(realAttacker);
		if(!colObj) return;
		switch(colObj.getCollisionObjectIndex())
		{
			case 23075:
			case 23031:
			case 23032:
			case 24399:
				break;
			case 24336:
				if(colObj.getVar("id").get_vector(0) < 100) return;
				if(colObj.getVar("id").get_vector(0) > 114) return;
				break;
			default:
				return;
		}
	}
	local mage = sq_ObjectToSQRCharacter(parentObj);
	if(mage.getVar("chaser").is_obj_vector(realAttacker))
		return;
	local chaser = mage.getVar("chaser").get_obj_vector(0);
	local colObj = sq_GetCNRDObjectToCollisionObject(chaser);
	if(colObj && colObj.getVar("state").get_vector(0) <= 12)
	{
		local pIntVec = sq_GetGlobalIntVector();
		sq_IntVectorClear(pIntVec);
		sq_IntVectorPush(pIntVec, damager.getXPos());
		sq_IntVectorPush(pIntVec, damager.getYPos());
		sq_IntVectorPush(pIntVec, damager.getZPos() + sq_GetHeightObject(damager) / 2);
		colObj.addSetStatePacket(13, pIntVec, STATE_PRIORITY_AUTO, false, "");
		local time = appendage.getVar("trem").get_ct_vector(0);
		time.Reset();
		time.Start(xuanwengongjijiange, 0);
	}
}

function onGetMyPassiveObject_clean(obj, PassiveObjectId, type)
{
	local count = obj.getMyPassiveObjectCount(PassiveObjectId);
	for (local i = 0; i < count; i++)
	{
		local object = obj.getMyPassiveObject(PassiveObjectId, i);
		if (object && sq_IsMyControlObject(object) && object.getVar().getBool(0) == false)
		{
			if(type == 1)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(4);
				obj.sq_SendCreatePassiveObjectPacket(24336, 0, -20, 0, 70);
			}
			object.sendDestroyPacket(true);
			object.getVar().setBool(0, true);
		}
	}
}

function IschaserValid(obj)
{
	if (!obj) return;
	local Current = 0;
	local time = obj.getVar("trem").get_ct_vector(0);
	local Validtime = xuanwengongjijiange;
	if (time != null)
	{
		Current = time.Get();
		if (Current > 0 && Current <= Validtime)
		{
			return true;
		}
	}
	return false;
}
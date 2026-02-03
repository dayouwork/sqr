


function onCreateObject_Fighter_Throw(obj, createObject)
{
	if(!obj) return;
	local roarCount = obj.getMyPassiveObjectCount(21005);      
	if(roarCount > 0)
	{
	local roarStun = obj.getMyPassiveObject(21005,0);
	local ani = roarStun.getCurrentAnimation();
		if(ani)
		{
			 local sizeRate = 270.0 / 100.0;
			ani.setImageRateFromOriginal(sizeRate, sizeRate);
			ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		sq_SetAttackBoundingBoxSizeRate(ani, sizeRate* 0.6, sizeRate* 0.6, sizeRate* 0.6);
		}
	}
	local roarexCount = obj.getMyPassiveObjectCount(21047);      
	if(roarexCount > 0)
	{
	local roarStun = obj.getMyPassiveObject(21047,0);
	local ani = roarStun.getCurrentAnimation();
		if(ani)
		{
			 local sizeRate = 270.0 / 100.0;
			ani.setImageRateFromOriginal(sizeRate, sizeRate);
			ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		sq_SetAttackBoundingBoxSizeRate(ani, sizeRate* 0.6, sizeRate* 0.6, sizeRate* 0.6);
		}
	}
	local object = sq_GetCNRDObjectToCollisionObject(createObject);
	if(!object) return;
	if(sq_GetSkillLevel(obj, 138) > 0 && obj.getCurrentSkillIndex() == 16)
	{
		local objectindex = object.getCollisionObjectIndex();
		if(object && objectindex == 21006)
		{
			local skill_level = sq_GetSkillLevel(obj, 16);
			local hitcount = sq_GetLevelData(obj, 16, 3, skill_level);
			local sizerate = sq_GetLevelData(obj, 16, 4, skill_level);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(16, 13, 0, 2.5 * hitcount.tofloat());
			obj.sq_StartWrite();
			obj.sq_WriteDword(attackBonusRate);
			obj.sq_WriteDword(-10);
			obj.sq_WriteDword(sizerate);
			obj.sq_SendCreatePassiveObjectPacket(24201, 0, 110, 1, 60);		
			object.sendDestroyPacket(true);
		}
	}
}

function onAfterSetState_FighterBuff(obj, state, datas, isResetTimer) {
    if (!obj) return;
    local index = obj.sq_GetVectorData(datas, 0);

    if (index == 37) {
        local time = obj.sq_GetLevelData(index, 0, sq_GetSkillLevel(obj, index));
        local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, index, true, "appendage/character/ap__fighter.nut", false);
        appendage.sq_SetValidTime(time);
        CNSquirrelAppendage.sq_Append(appendage, obj, obj, false);
        local rate = obj.sq_GetLevelData(index, 2, sq_GetSkillLevel(obj, index));
        local change_appendage = appendage.sq_getChangeStatus("mvitalpoint");
        if (!change_appendage) {
            change_appendage = appendage.sq_AddChangeStatus("mvitalpoint", obj, obj, 0, 50, false, rate);
        } else {
            change_appendage.clearParameter();
            change_appendage.addParameter(50, false, rate.tofloat());
        }
    }
    if (index == 91) {
        local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, index, true, "appendage/character/hearthings.nut", true);
        appendage.getVar("info").clear_vector();
        appendage.getVar("info").push_vector(obj.sq_GetIntData(91, 0) - 100);
    }
    if (index == 31) {
        local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, index, true, "character/fighter/appendage/ap_attackspeedup.nut", true);
        appendage.getVar("info").clear_vector();
        appendage.getVar("info").push_vector(obj.sq_GetLevelData(index, 3, sq_GetSkillLevel(obj, index)));
    }
}


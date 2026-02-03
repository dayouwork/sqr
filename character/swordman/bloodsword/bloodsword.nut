function onSetState_swordman_bloodsword(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0); 
	if(substate == 103)
	{
		if(obj.sq_IsMyControlObject())
		sq_SendCreatePassiveObjectPacket(obj, 48312, 0, 0, 0, 2000, obj.getDirection());
		obj.getVar().setBool(0, false); 
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.5, 1.5); 
	}
	else
	{
		obj.getVar().setBool(0, true); 
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 12.0, 12.0)
	}
}

function onProcCon_swordman_bloodsword(obj)
{
	if(!obj) return;
	if(obj.getVar().getBool(0) == false && sq_GetCurrentFrameIndex(obj) >= 11)
	{
		local Object = obj.getMyPassiveObject(48312, obj.getMyPassiveObjectCount(48312)-1); 
		if(Object)
		sq_SendHitObjectPacketWithNoStuck(obj, Object, 0, 0, 0); 
	}
	/*local Count = obj.getMyPassiveObjectCount(20066);
	for(local i=0;i<Count;++i)
	{
		local xuejianbaozha = obj.getMyPassiveObject(20066,i);
		if(xuejianbaozha)
		{
			if(xuejianbaozha.getVar("size").getBool(0) == false)
			{
				local size = obj.sq_GetIntData(103, 5) / 100;
					size = size.tofloat();
				local currentAni = sq_GetCurrentAnimation(xuejianbaozha);
				currentAni.setImageRateFromOriginal(size, size);
				currentAni.setAutoLayerWorkAnimationAddSizeRate(size);
				xuejianbaozha.getVar("size").setBool(0, true);
				if (obj.sq_GetSkillLevel(249) > 0)
				{
					local ani = sq_CreateAnimation("", "passiveobject/character/swordman/animation/bloodswordexplosion/bloodybeads/bsenhancedexplosion_16.ani");
					xuejianbaozha.setCurrentAnimation(ani);
					local currentAni = sq_GetCurrentAnimation(xuejianbaozha);
					currentAni.setImageRateFromOriginal(size, size);
					currentAni.setAutoLayerWorkAnimationAddSizeRate(size);
					sq_SetAttackBoundingBoxSizeRate(currentAni, size, size, size);
				}
				xuejianbaozha.getVar("size").setBool(0, true);
			}
		}
	}*/
}

function onAttack_swordman_bloodsword(obj, damager, boundingBox, isStuck)
{
	if(!obj || isStuck) return;
	if(obj.getVar().getBool(0) == false)
	obj.getVar().setBool(0, true); 
}

function onCreateObject_swordman_bloodsword(obj, createObject)
{
	if(!obj) return;
	if(createObject.isObjectType(OBJECTTYPE_PASSIVE))
	{
		local Object = sq_GetCNRDObjectToCollisionObject(createObject); 
		if(Object && Object.getCollisionObjectIndex() == 20066)
		{
			if(obj.sq_IsMyControlObject())
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false); 
		}
	}
}
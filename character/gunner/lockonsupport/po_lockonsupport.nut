function setCustomData_po_lockonsupport(obj, receiveData)
{
	if(!obj) return;
	local attackBonusRate = receiveData.readDword();
	local power = receiveData.readDword();
	local upForce = receiveData.readWord();
	local attackInfo = sq_GetCurrentAttackInfo(obj);
	sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
	sq_SetCurrentAttackPower(attackInfo, power);
	sq_SetCurrentAttacknUpForce(attackInfo, upForce);
	if (sq_BinaryGetReadSize() < receiveData.getSize())
	{
		local type = receiveData.readDword();
		local count = receiveData.readDword();
		local sizerate = receiveData.readDword();
		local prob = receiveData.readDword();
		local lv = receiveData.readDword();
		local time = receiveData.readDword();
		if(type <= 0) return;
		obj.getVar("attackBonusRate").clear_vector();
		obj.getVar("attackBonusRate").push_vector(attackBonusRate);
		obj.getVar("Status").clear_vector();
		obj.getVar("Status").push_vector(prob);
		obj.getVar("Status").push_vector(lv);
		obj.getVar("Status").push_vector(time);
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(10);
		obj.getVar("state").push_vector(0);
		obj.getVar("state").push_vector(type);
		obj.getVar("count").clear_vector();
		obj.getVar("count").push_vector(count);
		obj.getVar("size").clear_vector();
		obj.getVar("size").push_vector(sizerate);
		local UniqueId = sq_GetUniqueId(obj);
		obj.getVar("count").push_vector(UniqueId);
		obj.sendStateOnlyPacket(10);
		obj.flushSetStatePacket();
		if(type == 1)
		{
			sq_setCurrentAxisPos(obj, 0, sq_GetDistancePos(obj.getXPos(), obj.getDirection(), -90));
			sq_setCurrentAxisPos(obj, 2, 80);
		}
		if(type == 2)
		{
			sq_setCurrentAxisPos(obj, 0, sq_GetDistancePos(obj.getXPos(), obj.getDirection(), -90));
			sq_setCurrentAxisPos(obj, 2, receiveData.readDword() + 65);
		}
	}
}
function procAppend_po_lockonsupport(obj)
{
	if (!obj) return;
	local parentObj = obj.getTopCharacter();
	parentObj = sq_ObjectToSQRCharacter(parentObj);
	local state = obj.getVar("state").get_vector(0);
	local pAni = obj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(pAni);
	if(state == 10 && obj.getZPos() <= 0)
	{
		local type = obj.getVar("state").get_vector(2);
		if(type == 1)
		{
			obj.sendStateOnlyPacket(11);
			obj.flushSetStatePacket();
		}
		if(type == 2)
		{
			obj.sendStateOnlyPacket(12);
			obj.flushSetStatePacket();
		}
	}
	if(state == 11)
	{
		local startX = obj.getVar("move").get_vector(0);
		local endX = obj.getVar("move").get_vector(1);
		if(currentT < 120)
		{
			local dstX = sq_GetAccel(startX, endX, currentT, 120 ,true);
			sq_setCurrentAxisPos(obj, 0, dstX);
		}
		else if(currentT >= 120)
		{
			obj.sendStateOnlyPacket(12);
			obj.flushSetStatePacket();
		}
	}
	if (state == 12 && obj.getVar("lockon").get_vector(0) == 1)
	{
		local maxT = 500;
		if(currentT <= maxT)
		{
			local objectManager = obj.getObjectManager();
			for(local i = 0; i < objectManager.getCollisionObjectNumber(); i++)
			{
				local Enemy = objectManager.getCollisionObject(i);
				local dis = sq_GetDistanceObject(obj, Enemy, false);
				local disrate = 320 * (obj.getVar("size").get_vector(0).tofloat() / 100);
				if(Enemy
					&& obj.isEnemy(Enemy)
					&& Enemy.isObjectType(OBJECTTYPE_ACTIVE)
					&& Enemy.isInDamagableState(obj))
				{
					if(dis <= disrate && !obj.getVar("lockon").is_obj_vector(Enemy))
					{
						obj.getVar("lockon").push_obj_vector(Enemy);
						LockOn(Enemy, obj, "passiveobject/skillre/atgunner/animation/lockonsupport/target/lockonsupport_targetmarka_start_eff01.ani", 0, 0, 78, 0, 100, 1, 1, 1.0);
						LockOn(Enemy, obj, "passiveobject/skillre/atgunner/animation/lockonsupport/target/lockonsupport_targetmarka_loop_eff01.ani", 0, 0, 78, 0, 100, 1, 1, 1.0);
						Enemy = sq_GetCNRDObjectToActiveObject(Enemy);
						Enemy.getVar("count" + obj.getVar("count").get_vector(1)).clear_vector();
						Enemy.getVar("count" + obj.getVar("count").get_vector(1)).push_vector(obj.getVar("count").get_vector(0));
					}
				}
			}
		}
		if(obj.getVar("lockon").get_obj_vector_size() > 0 && obj.getVar("lockon").get_vector(1) == 0 && currentT > maxT)
		{
			local count = obj.getVar("count").get_vector(0);
			local delay = pAni.getDelaySum(4, 10);
			obj.setTimeEvent(0, 10 / obj.getVar("lockon").get_obj_vector_size(), 999999999, true);
			obj.getVar("lockon").set_vector(1, 1);
			obj.getVar("state").set_vector(1, 1);
		}
		if(obj.getVar("lockon").get_obj_vector_size() <= 0 && obj.getVar("state").get_vector(1) == 1)
		{
			sq_SendDestroyPacketPassiveObject(obj);
		}
	}
}

function onSendAttack_LockOn(obj, damager, passiveObject)
{
	local targetObj = sq_GetCNRDObjectToActiveObject(damager);
	if(passiveObject && targetObj)
	if(!targetObj.isDead())
	{
		sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(passiveObject), obj.getVar("attackBonusRate").get_vector(0));
		if(passiveObject.isMyControlObject())
			sq_SendHitObjectPacket(passiveObject, targetObj, 0, 0, 78);
	}
}

function onTimeEvent_po_lockonsupport(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return;
	if(timeEventIndex == 0)
	{
		local count = obj.getVar("count").get_vector(0);
		for(local i = 0; i < obj.getVar("lockon").get_obj_vector_size(); i++)
		{
			local Enemy = sq_GetCNRDObjectToActiveObject(obj.getVar("lockon").get_obj_vector(sq_getRandom(0, obj.getVar("lockon").get_obj_vector_size())));
			if(Enemy)
			{
				local xPos = sq_GetXPos(Enemy);
				local yPos = sq_GetYPos(Enemy);
				local zPos = sq_GetZPos(Enemy);
				locakonhit(Enemy, "passiveobject/skillre/atgunner/animation/lockonsupport/lockonsupport_hit0"+ sq_getRandom(1, 5) +"_eff01.ani", 0, 1, 78, 0, 100, 1, 1, 1.0, sq_getRandom(0, 1));
				onSendAttack_LockOn(obj, Enemy, obj);
				obj.sq_PlaySound("SNIPING_SHOT");
				sq_SetMyShake(obj,5,150);
				Enemy.getVar("count" + obj.getVar("count").get_vector(1)).set_vector(0, Enemy.getVar("count" + obj.getVar("count").get_vector(1)).get_vector(0) - 1);
				if(Enemy.getVar("count" + obj.getVar("count").get_vector(1)).get_vector(0) == 0)
				{
					obj.getVar("lockon").remove_obj_vector(Enemy);
					RemovelockonAni(Enemy, obj);
					locakonhit(Enemy, "passiveobject/skillre/atgunner/animation/lockonsupport/target/lockonsupport_targetmarka_end_eff01.ani", 0, 1, 78, 0, 100, 1, 1, 1.0, 0);
				}
			}
		}
	}
}


function setState_po_lockonsupport(obj, state, datas)
{
	if(!obj) return;
	local parentObj = obj.getTopCharacter();
	parentObj = sq_ObjectToSQRCharacter(parentObj);
	obj.getVar("state").set_vector(0, state);
	local state = obj.getVar("state").get_vector(0);
	if(state == 10)
	{
		local type = obj.getVar("state").get_vector(2);
		if(type == 1)
			obj.sq_SetMoveParticle("particle/grenadecenter.ptl", 0.0, 0.0);
		if(type == 2)
			obj.sq_SetMoveParticle("particle/grenadejump.ptl", 0.0, 0.0);
		obj.sq_PlaySound("THROW_GRENADE_LOOP", 24335);
		obj.sq_PlaySound("D_DAY_READY");
		obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/atgunner/animation/lockonsupport/lockonsupport_grenade_lockonrolling01.ani"));
	}else if (state == 11)
	{
		obj.stopSound(24335);
		obj.sq_RemoveMoveParticle();
		obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/atgunner/animation/lockonsupport/lockonsupport_grenade_lockonrolling01.ani"));
		local endx = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 20);
		obj.getVar("move").clear_vector();
		obj.getVar("move").push_vector(obj.getXPos());
		obj.getVar("move").push_vector(endx);
	}else if (state == 12)
	{
		obj.stopSound(24335);
		local attackInfo = sq_GetCustomAttackInfo(obj, 0);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetChangeStatusIntoAttackInfo(attackInfo, 0, ACTIVESTATUS_STUN, obj.getVar("Status").get_vector(0), obj.getVar("Status").get_vector(1), obj.getVar("Status").get_vector(2));
		obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/atgunner/animation/lockonsupport/lockonsupport_readya_grenadb01.ani"));
		obj.getVar("lockon").clear_vector();
		obj.getVar("lockon").push_vector(0);
		obj.getVar("lockon").push_vector(0);
		obj.getVar("lockon").clear_obj_vector();
	}
}

function onKeyFrameFlag_po_lockonsupport(obj, flagIndex)
{
	if (!obj) return;
	local parentObj = obj.getTopCharacter();
	parentObj = sq_ObjectToSQRCharacter(parentObj);
	local state = obj.getVar("state").get_vector(0);
	if(state == 12)
	{
		obj.getVar("lockon").set_vector(0, 1);
		locakonhit(obj, "passiveobject/skillre/atgunner/animation/lockonsupport/lockonsupport_readyb_floor_eff02.ani", 0, -1, 0, 0, obj.getVar("size").get_vector(0), 1, 2, 1.0, 0);
		locakonhit(obj, "passiveobject/skillre/atgunner/animation/lockonsupport/lockonsupport_readyb_eff01.ani", 0, -1, 0, 0, obj.getVar("size").get_vector(0), 1, 2, 1.0, 0);
		locakonhit(obj, "passiveobject/skillre/atgunner/animation/lockonsupport/lockonsupport_readyb_back_eff01.ani", 0, -1, 0, 0, obj.getVar("size").get_vector(0), 1, 2, 1.0, 0);
	}
	return true;
}

function onEndCurrentAni_po_lockonsupport(obj)
{
	if(!obj) return;
	local state = obj.getVar("state").get_vector(0);
	if(obj.isMyControlObject())
	{
		if(state == 12 && obj.getVar("state").get_vector(1) == 0)
		{
			sq_SendDestroyPacketPassiveObject(obj);
		}
		if(state < 10)
		sq_SendDestroyPacketPassiveObject(obj);
	}
}
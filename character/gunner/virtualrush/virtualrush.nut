function checkExecutableSkill_virtualrush(obj)
{
	if(!obj) return false;
	if(obj.getVar("HS_1_bool").getBool(0) == true && obj.getVar("HS_1_bool").getBool(1) == true)
		return false;
	if(geths1_virtualrush(obj) == true && obj.getVar("flag").get_vector(1) == 0)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(124, STATE_PRIORITY_USER, true);
		obj.getVar("flag").set_vector(1, 1);
		return true;
	}else if(obj.getVar("HS_1_bool").getBool(0) == false || obj.getVar("HS_1_bool").getBool(1) == false)
	{
		local b_useskill = obj.sq_IsUseSkill(124);
		if(b_useskill)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(0);
			obj.sq_AddSetStatePacket(124, STATE_PRIORITY_USER, true);
			return true;
		}
	}
	return false;
}

function geths1_virtualrush(obj)
{
	local count = obj.getMyPassiveObjectCount(24240);
	for( local i = 0; i < count; ++i)
	{
		local object = obj.getMyPassiveObject(24240, i);
		if(object)
		{
			if (object.getVar("state").get_vector(0) == 12)
			{
				return true;
			}
		}
	}
	return false;
}

function checkCommandEnable_virtualrush(obj)
{
	if(!obj) return false;
	return true;
}

function onSetState_virtualrush(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	switch (subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(91);
			obj.sq_PlaySound("GN_VIRTUALRUSH_01");
			obj.sq_PlaySound("VIRTUALRUSH_START");
			local skillLevel = sq_GetSkillLevel(obj, 124);
			local castTime = sq_GetCastTime(obj, 124, skillLevel);
			local animation = sq_GetCurrentAnimation(obj);
			sq_SetFrameDelayTime(animation, 3, castTime);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			sq_StartDrawCastGauge(obj, castTime, true);
			obj.getVar("hs1_state_12").clear_vector();
			obj.getVar("hs1_state_12").push_vector(0);
			obj.getVar("hs1_state_12").push_vector(0);
			obj.getVar("flag").clear_vector();
			obj.getVar("flag").push_vector(0);
			obj.getVar("flag").push_vector(0);
			obj.getVar("vtlexppointmark").clear_vector();
			obj.getVar("vtlexppointmark").push_vector(sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 180));
			obj.getVar("vtlexppointmark").push_vector(obj.getYPos());
			obj.getVar("summonum").clear_vector();
			obj.getVar("summonum").push_vector(0);
			obj.getVar("skill").clear_vector();
			obj.getVar("skill").push_vector(0);
			obj.getVar("skill").push_vector(0);
			obj.getVar("skill").push_vector(0);
			obj.getVar("skill").push_vector(0);
			obj.getVar("skill").push_vector(0);
			obj.getVar("skill").push_vector(0);
			obj.getVar("skill").push_vector(0);
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/gunner/virtualrush/ap_virtualrush.nut"))
			{
				CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/gunner/virtualrush/ap_virtualrush.nut");
			}
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 124, false, "character/gunner/virtualrush/ap_virtualrush.nut", true);
			appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), 124, sq_GetSkillLevel(obj, 124));
			CNSquirrelAppendage.sq_AppendAppendageID(appendage, obj, obj, 124, true);
		break;
		case 1:
			obj.sq_SetCurrentAnimation(92);
			obj.sq_PlaySound("GN_VIRTUALRUSH_02");
			obj.sq_IsEnterSkillLastKeyUnits(124);
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotgunnerback1_00.ani", 0, 0, 0, 0, 100, 1.0, 1, 1);
		break;
		case 2:
			obj.sq_SetCurrentAnimation(93);
			obj.sq_PlaySound("GN_VIRTUALRUSH_03");
			obj.sq_PlaySound("VIRTUALRUSH_END");
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotgunnerback2_00.ani", 0, 0, 0, 0, 100, 1.0, 1, 0);
			if(obj.getVar("flag").get_vector(0) == 0)
			{
				local count = obj.getMyPassiveObjectCount(24240);
				for( local i = 0; i < count; ++i)
				{
					local object = obj.getMyPassiveObject(24240, i);
					if(object)
					{
						local objectstate = object.getVar("state").get_vector(0);
						if(objectstate == 124)
						{
							if(object.getVar("state").get_vector(1) == 0 || object.getVar("state").get_vector(1) == 1)
							{
								local pIntVec = sq_GetGlobalIntVector();
								sq_IntVectorClear(pIntVec);
								sq_IntVectorPush(pIntVec, 2);
								object.addSetStatePacket(124, pIntVec, STATE_PRIORITY_AUTO, false, "");
							}
						}
						if(objectstate == 240)
						{
							if(object.getVar("state").get_vector(1) == 0 || object.getVar("state").get_vector(1) == 1)
							{
								local pIntVec = sq_GetGlobalIntVector();
								sq_IntVectorClear(pIntVec);
								sq_IntVectorPush(pIntVec, 2);
								object.addSetStatePacket(240, pIntVec, STATE_PRIORITY_AUTO, false, "");
							}
						}
					}
				}
			}
		break;
	}
}

function onProcCon_virtualrush(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local pAni = obj.getCurrentAnimation();
	local frmIndex = obj.sq_GetCurrentFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
	switch (substate)
	{
		case 0:
			if(obj.getVar("hs1_state_12").get_vector(0) == 0 && frmIndex >= 4)
			{
				local count = obj.getMyPassiveObjectCount(24240);
				for( local i = 0; i < count; ++i)
				{
					local object = obj.getMyPassiveObject(24240, i);
					if(object)
					{
						if (object.getVar("state").get_vector(0) == 0 && obj.getVar("hs1_state_12").get_vector(1) == 0)
						{
							local pIntVec = sq_GetGlobalIntVector();
							sq_IntVectorClear(pIntVec);
							sq_IntVectorPush(pIntVec, sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 180));
							sq_IntVectorPush(pIntVec, obj.getYPos());
							sq_IntVectorPush(pIntVec, 260);
							obj.sq_WriteDword(obj.getVar("vtlexppointmark").get_vector(0));
							obj.sq_WriteDword(obj.getVar("vtlexppointmark").get_vector(1));
							object.addSetStatePacket(12, pIntVec, STATE_PRIORITY_AUTO, false, "");
							obj.sq_StartWrite();
							obj.sq_WriteDword(124);
							obj.sq_WriteDword(0);
							obj.sq_WriteDword(obj.getVar("vtlexppointmark").get_vector(0));
							obj.sq_WriteDword(obj.getVar("vtlexppointmark").get_vector(1));
							obj.sq_SendCreatePassiveObjectPacket(24240, 0, 180, 0, 0);
							obj.getVar("hs1_state_12").set_vector(1, 1);
						}
					}
				}
				obj.getVar("hs1_state_12").set_vector(0, 1);
			}
		break;
		case 1:
			if(obj.isDownSkillLastKey() && frmIndex >= 3 && obj.getVar("flag").get_vector(0) == 0)
			{
				local posX = obj.getXPos();
				local posY = obj.getYPos();
				local offsetX = 130;
				offsetX = obj.sq_GetDistancePos(posX, obj.sq_GetDirection(), offsetX);
				local vx = 800;
				local vy = 800;
				obj.sq_AddAimPointMark(offsetX, posY, vx.tointeger(), vy.tointeger());
				obj.getVar("flag").set_vector(0, 1);
			}
			if(!obj.isDownSkillLastKey() && frmIndex >= 3 || obj.getVar("flag").get_vector(0) == 1 && currentT >= 900)
			{
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(2);
				obj.sq_AddSetStatePacket(124, STATE_PRIORITY_USER, true);
			}
		break;
	}
}

function onEndState_virtualrush(obj, new_state)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	if(substate == 1)
	{
		if(obj.getVar("flag").get_vector(0) == 1)
		{
			local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/teleport/teleportfield_start.ani");
			local pooledObj = sq_CreatePooledObject(ani,true);
			pooledObj.setCurrentPos(obj.getVar("vtlexppointmark").get_vector(0) ,obj.getVar("vtlexppointmark").get_vector(1) + 1, 0);
			pooledObj.setCurrentDirection(obj.getDirection());
			sq_AddObject(obj,pooledObj,2,false);
			local count = obj.getMyPassiveObjectCount(24240);
			for( local i = 0; i < count; ++i)
			{
				local object = obj.getMyPassiveObject(24240, i);
				if(object)
				{
					local objectstate = object.getVar("state").get_vector(0);
					if(objectstate == 124)
					{
						if(object.getVar("state").get_vector(1) == 0 || object.getVar("state").get_vector(1) == 1)
						{
							local pIntVec = sq_GetGlobalIntVector();
							sq_IntVectorClear(pIntVec);
							sq_IntVectorPush(pIntVec, 2);
							object.addSetStatePacket(124, pIntVec, STATE_PRIORITY_AUTO, false, "");
						}
					}
					if(objectstate == 240)
					{
						if(object.getVar("state").get_vector(1) == 0 || object.getVar("state").get_vector(1) == 1)
						{
							local index = null;
							local summoindex = object.getVar("summonumindex").get_vector(0);
							if(summoindex == 27) index = "character/gunner/effect/animation/virtualrush/teleport/teleportrx78start_00.ani";
							if(summoindex == 28) index = "character/gunner/effect/animation/virtualrush/teleport/teleportez8start_00.ani";
							if(summoindex == 58) index = "character/gunner/effect/animation/virtualrush/teleport/teleportheadingrx78start_00.ani";
							if(summoindex == 59) index = "character/gunner/effect/animation/virtualrush/teleport/teleportfirerx78start_00.ani";
							if(summoindex == 60) index = "character/gunner/effect/animation/virtualrush/teleport/teleporthealrx78start_00.ani";
							if(summoindex == 83) index = "character/gunner/effect/animation/virtualrush/teleport/teleportsparrowfactorystart_00.ani";
							if(summoindex == 84) index = "character/gunner/effect/animation/virtualrush/teleport/teleportsparrowstart_00.ani";
							if(summoindex == 105) index = "character/gunner/effect/animation/virtualrush/teleport/teleportez8exstart_00.ani";
							if(summoindex == 123) index = "character/gunner/effect/animation/virtualrush/teleport/teleporth1start_00.ani";
							if(summoindex == 122) index = "character/gunner/effect/animation/virtualrush/teleport/teleportd1start_00.ani";
							if(summoindex == 121) index = "character/gunner/effect/animation/virtualrush/teleport/teleportg1start_00.ani";
							if(summoindex == 120) index = "character/gunner/effect/animation/virtualrush/teleport/teleportt1start_00.ani";
							if(summoindex == 119) index = "character/gunner/effect/animation/virtualrush/teleport/teleports1start_00.ani";
							AddaAni_Als(object, "", index, 0, 0, 0, 0, 100, 1.0, 1, 0);
							local pIntVec = sq_GetGlobalIntVector();
							sq_IntVectorClear(pIntVec);
							sq_IntVectorPush(pIntVec, 3);
							object.addSetStatePacket(240, pIntVec, STATE_PRIORITY_AUTO, false, "");
						}
					}
				}
			}
			local posX = obj.getXPos();
			local posY = obj.getYPos();
			local aimPosX = obj.sq_GetAimPosX(posX, posY, false);
			local aimPosY = obj.sq_GetAimPosY(posX, posY, false);
			obj.getVar("vtlexppointmark").set_vector(0, aimPosX);
			obj.getVar("vtlexppointmark").set_vector(1, aimPosY);
			obj.sq_RemoveAimPointMark();

			local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/teleport/teleportfield_end.ani");
			local pooledObj = sq_CreatePooledObject(ani,true);
			pooledObj.setCurrentPos(obj.getVar("vtlexppointmark").get_vector(0) ,obj.getVar("vtlexppointmark").get_vector(1) + 1, 0);
			pooledObj.setCurrentDirection(obj.getDirection());
			sq_AddObject(obj,pooledObj,2,false);
			obj.getVar("flag").set_vector(0, 2);
		}
	}
	if(substate == 0)
		sq_EndDrawCastGauge(obj);
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/gunner/virtualrush/ap_virtualrush.nut"))
		{
			CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/gunner/virtualrush/ap_virtualrush.nut");
		}
	}
}

function onEndCurrentAni_virtualrush(obj)
{
	if(!obj) return;
	if(!obj.sq_IsMyControlObject()) return;
	local subState = obj.getSkillSubState();
	switch (subState)
	{
		case 0:
		case 2:
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
		break;
	}
}
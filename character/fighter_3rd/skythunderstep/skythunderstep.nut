function checkExecutableSkill_skythunderstep(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_skythunderstep);
	if (isUse) 
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_skythunderstep, STATE_PRIORITY_IGNORE_FORCE, true);
	return true;
	}
return false;
}



function checkCommandEnable_skythunderstep(obj)
{
	if (!obj) return false;
	local state = obj.sq_GetState();
	if (state == STATE_STAND)
	return true;
	if(state == STATE_ATTACK)
	{
	return true;
	}
	return true;
}


function onSetState_skythunderstep(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
	obj.sq_SetCurrentAnimation(0);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local appendage = sq_AttractToMe(obj, 600, 0, 6000);
	obj.getVar("skythunderstep").setAppendage(0,appendage);
	}
	if(substate == 2)
	{
	obj.sq_SetCurrentAnimation(189);
	obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_skythunderstepdash);
	local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_skythunderstep , STATE_skythunderstep, 1, 1.0);
	obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
	obj.setTimeEvent(0, 30, 30, false);
	local ani = obj.getCurrentAnimation();
	local delay = ani.getDelaySum(false);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local ndelay = ani.getDelaySum(false);
	local speed = delay.tofloat() / ndelay.tofloat();
	als_ani(obj, "character/fighter/effect/animation/skythunderstep/start/skythunderstep_start_windblow.ani", 0, 0, 60, 0, 150, 0, 0, speed);
	obj.getVar().clear_vector();
	obj.getVar().push_vector(delay);
	}
	if(substate == 3)
	{
	obj.sq_SetCurrentAnimation(191);
	local ani = obj.getCurrentAnimation();
	local delay = ani.getDelaySum(false);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local ndelay = ani.getDelaySum(false);
	local speed = delay.tofloat() / ndelay.tofloat();
	obj.getVar().clear_vector();
	obj.getVar().push_vector(delay);
	local skythunderstep1 = "character/fighter/effect/animation/skythunderstep/loop/skythunderstep_attraction_energy.ani";
	image_Create_skythunderstep(obj, skythunderstep1, ENUM_DRAWLAYER_NORMAL, 0, 0, 0, 0, 100, 0, 100, "skythunderstep1", speed);
	}
	if(substate == 4)
	{
	obj.sq_SetCurrentAnimation(192);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	obj.getVar().clear_vector();
	obj.getVar().push_vector(obj.getZPos());
	local appendage = obj.getVar("skythunderstep").getAppendage(0);
	if(appendage)
		appendage.setValid(false);
	}
}

function onEndCurrentAni_skythunderstep(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(2)
					obj.sq_AddSetStatePacket(STATE_skythunderstep, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 2)
	{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(3)
					obj.sq_AddSetStatePacket(STATE_skythunderstep, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 3)
	{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(4)
					obj.sq_AddSetStatePacket(STATE_skythunderstep, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 4)
	{
					obj.sq_IntVectClear()
					obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function onEndState_skythunderstep(obj, new_state)
{
	if(!obj) return;
	if(new_state != STATE_skythunderstep)
	{
		local appendage = obj.getVar("skythunderstep").getAppendage(0);
		if(appendage)
			appendage.setValid(false);
	}
}

function onProc_skythunderstep(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local Ani = obj.sq_GetCurrentAni();
	local currentT = sq_GetCurrentTime(Ani);
	local frameindex = sq_GetCurrentFrameIndex(obj);
	if (substate == 1)
	{
			local ani = obj.getCurrentAnimation();
			local currentT = sq_GetCurrentTime(ani);//������������
			local fireT = ani.getDelaySum(false);//������
			local objVar = obj.getVar();//����
			local startX = objVar.get_vector(0);
			if(startX != 0)
			{
				local dstX = sq_GetDistancePos(startX, obj.getDirection(), sq_GetUniformVelocity(0, 300, currentT, fireT));
				if(obj.isMovablePos(dstX, obj.getYPos()))//���ʦ��ӹ
					sq_setCurrentAxisPos(obj, 0, dstX);//���x���
				//������ʦ��ӹ��?0 ������
				else
					objVar.set_vector(0,0);
			}
	}
	if (substate == 3)
	{
			sq_setCurrentAxisPos(obj, 2, 80);//���z���
	}
	if (substate == 4)
	{
			local ani = obj.getCurrentAnimation();
			local currentT = sq_GetCurrentTime(ani);//������������
			local fireT = ani.getDelaySum(false);//������
			local objVar = obj.getVar();//����
			local startZ = objVar.get_vector(0);
			local dstZ = sq_GetUniformVelocity(startZ, 0, currentT, fireT);
			sq_setCurrentAxisPos(obj, 2, dstZ);//���z���
	}
}

function onAttack_skythunderstep(obj, damager, boundingBox, isStuck)//����̪٤��������
{
	if (!obj || !damager) return;
	
	sq_EffectLayerAppendage(damager,sq_RGB(255, 255, 255),150,0,0,240);	//����̪٤����������ʥ����?������
}

function onKeyFrameFlag_skythunderstep(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	local ani = obj.getCurrentAnimation();
	local objVar = obj.getVar();//����
	local delay = objVar.get_vector(0);
	local ndelay = ani.getDelaySum(false);
	local speed = delay.tofloat() / ndelay.tofloat();
	if(substate == 2)
	{
		if (flagIndex == 10001)
		{
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loop/skythunderstep_loop5_front_fx02.ani", 0, 0, 0, 0, 100, 0, 0, speed);
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loop/skythunderstep_loop_5_body_shadow_dodge.ani", 0, 0, 0, 0, 100, 0, 0, speed);
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loop/skythunderstep_loop_5_back_fx10.ani", 0, 0, 0, 0, 100, 0, 0, speed);
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loop/skythunderstep_loop1_shadow_fx01.ani", 0, 0, 0, 0, 100, 0, 0, speed);
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loop/skythunderstep_loop2_shadow_fx07.ani", 0, 0, 0, 0, 100, 0, 0, speed);
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loop/skythunderstep_loop3_shadow_fx13.ani", 0, 0, 0, 0, 100, 0, 0, speed);
		}
		if (flagIndex == 10002)
		{
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loopeffect/skythunderstep_loop_5_back_fx02.ani", 0, 0, 60, 0, 100, 0, 0, speed);
		}
		if (flagIndex == 10003)
		{
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loopeffect/skythunderstep_loop_5_back_fx02.ani", 0, 0, 60, 0, 100, 0, 0, speed);
		}
		if (flagIndex == 10004)
		{
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loopeffect/skythunderstep_loop_5_back_fx02.ani", 0, 0, 60, 0, 100, 0, 0, speed);
		}
		if (flagIndex == 10005)
		{
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loopeffect/skythunderstep_loop_5_back_fx02.ani", 0, 0, 60, 0, 100, 0, 0, speed);
		}
		if (flagIndex == 10006)
		{
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loopeffect/skythunderstep_loop_5_back_fx02.ani", 0, 0, 60, 0, 100, 0, 0, speed);
			als_ani(obj, "character/fighter/effect/animation/skythunderstep/loopeffect/skythunderstep_loop_5_back_fx02.ani", 0, 0, 60, 0, 100, 0, 0, speed);
		}
	}
	if(substate == 3)
	{
		if (flagIndex == 10001)
		{
			local skythunderstep = "character/fighter/effect/animation/skythunderstep/end/skythunderstep_ft_shadow_end_01.ani";
			image_Create_skythunderstep(obj, skythunderstep, ENUM_DRAWLAYER_NORMAL, 0, 0, -70, 0, 100, 0, 100, "skythunderstep", speed);
		}
	}
	if(substate == 4)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(401);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 0, 0, 0);
		}
	}
	return true;
}

function onTimeEvent_skythunderstep(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return;
		if(timeEventIndex == 0)
			{
				obj.resetHitObjectList();
			}
}

function image_Create_skythunderstep(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,Xpos,Ypos,Zpos,angle,sizeRate,Parent,Speed,Push_obj,SpeedRate)
{
	local image = sq_CreateDrawOnlyObject(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), Xpos);
	image.setCurrentPos(posX,obj.getYPos() + Ypos,obj.getZPos() + Zpos);
	local rotate = angle.tointeger() * 0.017453;
	image.setCustomRotate(true,rotate);
	local imageAni = image.getCurrentAnimation();
	local size = sizeRate.tofloat() / 100.0;
	imageAni.setSpeedRate(100.0 * SpeedRate);
	imageAni.Proc();
	imageAni.setImageRateFromOriginal(size, size);
	imageAni.setAutoLayerWorkAnimationAddSizeRate(size);
	if (Speed == 101) 
	{
			image.setCurrentDirection(0);
	}
	if (Speed == 102) 
	{
			image.setCurrentDirection(1);
	}
	else
	{
			image.setCurrentDirection(obj.getDirection());
	}
}

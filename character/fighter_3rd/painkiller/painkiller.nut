function checkExecutableSkill_painkiller(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_painkiller);
	if (isUse) 
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_painkiller, STATE_PRIORITY_IGNORE_FORCE, true);
	return true;
	}
return false;
}



function checkCommandEnable_painkiller(obj)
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


function onSetState_painkiller(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_painkillerready_body);
	}
	if(substate == 1)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_painkillerstart_body);
	obj.getVar().clear_vector();
	obj.getVar().push_vector(obj.getXPos());
	}
	if(substate == 2)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_painkillerattacka_body);
	obj.getVar().clear_vector();
	obj.getVar().push_vector(obj.getXPos());
	obj.sq_StartWrite();
	obj.sq_WriteDword(361);
	obj.sq_SendCreatePassiveObjectPacket(24333, 0, 0, 0, 0);
	}
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
		SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_painkiller(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(1)
					obj.sq_AddSetStatePacket(STATE_painkiller, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 1)
	{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(2)
					obj.sq_AddSetStatePacket(STATE_painkiller, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 2)
	{
					obj.sq_IntVectClear()
					obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}



function onKeyFrameFlag_painkiller(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
	if (flagIndex == 0)
		{

		}
	}
	return true;
}

function onProc_painkiller(obj)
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
				local dstX = sq_GetDistancePos(startX, obj.getDirection(), sq_GetUniformVelocity(0, 100, currentT, fireT));
				if(obj.isMovablePos(dstX, obj.getYPos()))//���ʦ��ӹ
					sq_setCurrentAxisPos(obj, 0, dstX);//���x���
				//������ʦ��ӹ��?0 ������
				else
					objVar.set_vector(0,0);
			}

			local dstZ = sq_GetUniformVelocity(200, 0, currentT, fireT);
			sq_setCurrentAxisPos(obj, 2, dstZ);//���z���
	}
	if (substate == 2)
	{
			local ani = obj.getCurrentAnimation();
			local currentT = sq_GetCurrentTime(ani);//������������
			local fireT = ani.getDelaySum(false);//������
			local objVar = obj.getVar();//����
			local startX = objVar.get_vector(0);
			if(startX != 0)
			{
				local dstX = sq_GetDistancePos(startX, obj.getDirection(), sq_GetUniformVelocity(0, 80, currentT/20, fireT));
				if(obj.isMovablePos(dstX, obj.getYPos()))//���ʦ��ӹ
					sq_setCurrentAxisPos(obj, 0, dstX);//���x���
				//������ʦ��ӹ��?0 ������
				else
					objVar.set_vector(0,0);
			}

			local dstZ = sq_GetUniformVelocity(0, 0, currentT, fireT);
			sq_setCurrentAxisPos(obj, 2, dstZ);//���z���
	}
}

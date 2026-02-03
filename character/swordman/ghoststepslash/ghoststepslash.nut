

function onSetState_ghoststepslash(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();

	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(18);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
	if(substate == 1)
	{
			obj.sq_PlaySound("GHOSTSLASH_CRY");
			obj.sq_SetCurrentAnimation(19);
			local size = sq_GetIntData(obj, 60, 1) - 75;
			obj.sq_StartWrite();
			obj.sq_WriteDword(102);
			obj.sq_SendCreatePassiveObjectPacket(24398, 0, 130 -size, 0, 0);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			locakonhit(obj, "character/swordman/effect/animation/ghoststepslash/dust.ani", 0, 0, 0, 0, 100, 0, 1, 1.0, 0);
			locakonhit(obj, "character/swordman/effect/animation/ghoststepslash/move.ani", 0, 0, 0, 0, 100, 1, 1, 1.0, 0);
			obj.getVar().clear_vector();
			obj.getVar().push_vector(obj.getXPos());
	}
}

function onEndCurrentAni_ghoststepslash(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(1)
		obj.sq_AddSetStatePacket(152, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 1)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function onProc_ghoststepslash(obj)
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
				local dstX = sq_GetDistancePos(startX, obj.getDirection(), sq_GetUniformVelocity(0, 300, currentT*15, fireT));
				if(obj.isMovablePos(dstX, obj.getYPos()))//���ʦ��ӹ
					sq_setCurrentAxisPos(obj, 0, dstX);//���x���
				//������ʦ��ӹ��?0 ������
				else
					objVar.set_vector(0,0);
			}
	}

}


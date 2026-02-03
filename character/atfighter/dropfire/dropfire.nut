


//���죺����ʫ������������ ��?ʦ������������
function checkExecutableSkill_atfighter_dropfire(obj)
{
	if(!obj) return false;//������?null������ʣ

	local isUse = obj.sq_IsUseSkill(SKILL_ATFIGHTER_DROPFIRE);//������ʦ����������� ��������?������

	if(isUse)//������ݻܨ��isUse??
	{
		local subState = (obj.getState()==6)?1:0;//����������
		if(sq_GetSkillLevel(obj, 234) > 0)
		{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(2); // substate
		obj.sq_AddSetStatePacket(STATE_ATFIGHTER_DROPFIRE, STATE_PRIORITY_USER, true);//ۡ������
		return true;//����?
		}
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(subState); // substate
		obj.sq_AddSetStatePacket(STATE_ATFIGHTER_DROPFIRE, STATE_PRIORITY_USER, true);//ۡ������
		return true;//����?
	}

	return false;//�����߾��������������ʣ
}

//���죺��?����?������
function checkCommandEnable_atfighter_dropfire(obj)
{
	if(!obj) return false;//��������?null����ʣ

	local state = obj.sq_GetState();//��������������ݷ?����ݻܨ��state

	if(state == STATE_STAND)//������������ء��ԯ�
		return true;//����?

	if(state == STATE_ATTACK)//��������������̪
	{
		return obj.sq_IsCommandEnable(SKILL_ATFIGHTER_DROPFIRE); // 
	}


	return true;//����?
}

// ���죺�������state ������������������������
function onSetState_atfighter_dropfire(obj, state, datas, isResetTimer)
{
	if(!obj) return;//��������?null������

	obj.sq_StopMove();//����������
	obj.sq_ZStop();//�����ժ

	local subState = obj.sq_GetVectorData(datas, 0);//������Φ�����0��?
	obj.setSkillSubState(subState);//����������������

	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_ATFIGHTER_ATDROPFIRE_BODY_JUMP);

			local moveX = 80;//����x����
			local moveZ = 60;//߾�z����
			local moveTime = 150;//���������
			obj.getVar().clear_vector();//?�
			obj.getVar().push_vector(moveTime);//���������
			obj.getVar().push_vector(obj.getXPos());//���x���
			obj.getVar().push_vector(obj.getZPos());//���z���
			obj.getVar().push_vector(moveX);//���x����
			obj.getVar().push_vector(moveZ);//���z����

			//���ap��ߢ�ap
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atfighter/dropfire/ap_dropfire.nut"))
				CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/atfighter/dropfire/ap_dropfire.nut");

			//ݾʥ���ap
			CNSquirrelAppendage.sq_AppendAppendage(obj, obj, SKILL_ATFIGHTER_DROPFIRE, false, "character/atfighter/dropfire/ap_dropfire.nut", true);
			break;
		case 1:
			//���ap��ߢ�ap
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atfighter/dropfire/ap_dropfire.nut"))
				CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/atfighter/dropfire/ap_dropfire.nut");

			obj.sq_SetCurrentAnimation(CUSTOM_ANI_ATFIGHTER_ATDROPFIRE_BODY);

			local moveX = 75;//����x����
			obj.getVar().clear_vector();//?�
			obj.getVar().push_vector(obj.getXPos());//���x���
			obj.getVar().push_vector(obj.getZPos());//���z���
			obj.getVar().push_vector(moveX);//���x����

			obj.getVar().setBool(0, false);//��Ө������ӹ�����

			obj.sq_PlaySound("MF_DROP_FIRE");//��ۯ���
			break;
		case 2:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_ATFIGHTER_ATDROPFIRE_BODY);
			obj.sq_PlaySound("MF_DROP_FIRE");//��ۯ���
			break;
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);//������
}

//��������������Ө��������
function onProc_atfighter_dropfire(obj)
{
	if(!obj) return;

	local subState = obj.getSkillSubState();//������������������
	if(subState == 0)//߾�
	{
		local currentT = obj.sq_GetStateTimer();//��������
		local fireT = obj.getVar().get_vector(0);//������

		local moveX = obj.getVar().get_vector(3);//��������x����
		local dstX = sq_GetDistancePos(obj.getVar().get_vector(1),
									   obj.getDirection(),
									   sq_GetUniformVelocity(0, moveX, currentT, fireT));//����۰���ߩ�����?

		if(obj.isMovablePos(dstX, obj.getYPos()))//����x���ʦ��ӹ
			sq_setCurrentAxisPos(obj, 0, dstX);//��������x���
		else
		{
			local offset = sq_Abs(dstX - obj.getXPos());
			if(offset != 0)
				obj.getVar().set_vector(3, (moveX > 0) ? moveX - offset : moveX + offset);
		}
		
		local dstZ = obj.getVar().get_vector(2) + obj.getVar().get_vector(4) * sq_SinTable(sq_GetUniformVelocity(0, 90, currentT, fireT));
		sq_setCurrentAxisPos(obj, 2, dstZ.tointeger());//��������z���

		if(currentT >= fireT && obj.sq_IsMyControlObject())//��ӹ������
		{
			//������ժ����
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1); // substate
			obj.sq_AddSetStatePacket(STATE_ATFIGHTER_DROPFIRE, STATE_PRIORITY_USER, true);//ۡ������
		}
	}
	else if(subState == 1)//��ժ
	{
		local pAni = obj.getCurrentAnimation();//����ani
		local currentT = obj.sq_GetStateTimer();//��������
		local fireT = pAni.getDelaySum(0, 1);//������

		local moveX = obj.getVar().get_vector(2);//��������x����

		if(obj.getZPos() != 0)
		{
			local dstX = sq_GetDistancePos(obj.getVar().get_vector(0),
										   obj.getDirection(),
										   sq_GetUniformVelocity(0, moveX, currentT, fireT));//����۰���ߩ�����?

			if(obj.isMovablePos(dstX, obj.getYPos()))//����x���ʦ��ӹ
				sq_setCurrentAxisPos(obj, 0, dstX);//��������x���
			else
			{
				local offset = sq_Abs(dstX - obj.getXPos());
				if(offset != 0)
					obj.getVar().set_vector(2, (moveX > 0) ? moveX - offset : moveX + offset);
			}

			local dstZ = obj.getVar().get_vector(1) * sq_SinTable(sq_GetUniformVelocity(90, 180, currentT, fireT));
			sq_setCurrentAxisPos(obj, 2, dstZ.tointeger());//��������z���
		}
		else if(obj.getVar().getBool(0) == false)
		{
			obj.getVar().setBool(0, true);//��?true �����

			if(obj.sq_IsMyControlObject())
			{
				local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_ATFIGHTER_DROPFIRE, STATE_ATFIGHTER_DROPFIRE, 0, 1.0);//����ڪ����̪��
				obj.sq_StartWrite();
				obj.sq_WriteDword(SKILL_ATFIGHTER_DROPFIRE);	//������������
				obj.sq_WriteDword(attackBonusRate);	// ������̪��
				obj.sq_SendCreatePassiveObjectPacket(24375, 0, 55, 0, 0);//��������
			}
		}
	}
}

function onKeyFrameFlag_atfighter_dropfire(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 2)
	{
		if (flagIndex == 10001)
		{
				local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_ATFIGHTER_DROPFIRE, STATE_ATFIGHTER_DROPFIRE, 0, 2.0);//����ڪ����̪��
				obj.sq_StartWrite();
				obj.sq_WriteDword(SKILL_ATFIGHTER_DROPFIRE);	//������������
				obj.sq_WriteDword(attackBonusRate);	// ������̪��
				obj.sq_SendCreatePassiveObjectPacket(24375, 0, 55, 0, 0);//��������
				obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);//��ʥ������������У�����?��ء����
		}
	}
	return true;
}


//���죺̿���ۯani��
function onEndCurrentAni_atfighter_dropfire(obj)
{
	if(!obj) return;

	local subState = obj.getSkillSubState();//������������������
	if(subState == 1 && obj.sq_IsMyControlObject())
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);//��ʥ������������У�����?��ء����
}

//̿��������
function onEndState_atfighter_dropfire(obj, new_state)
{
	if(!obj) return;

	if(new_state != STATE_ATFIGHTER_DROPFIRE)
	{
		//���ap��ߢ�ap
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atfighter/dropfire/ap_dropfire.nut"))
			CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/atfighter/dropfire/ap_dropfire.nut");
	}
}


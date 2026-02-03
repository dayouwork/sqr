


//���죺����ʫ������������ ��?ʦ������������
function checkExecutableSkill_swordman_slashofboom(obj)
{
	if(!obj) return false;//������?null������ʣ

	local isUse = obj.sq_IsUseSkill(SKILL_SWORDMAN_SLASHOFBOOM);//������������SKILL_SWORDMAN_SLASHOFBOOM����?ݷ?����ݻܨ��isUse

	if(isUse)//������ݻܨ��isUse??
	{
		//����?
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0); // substate
		obj.sq_AddSetStatePacket(STATE_SWORDMAN_SLASHOFBOOM, STATE_PRIORITY_USER, true);//����������
		return true;//����?
	}

	return false;//�����߾��������������ʣ
}


//���죺��?����?������
function checkCommandEnable_swordman_slashofboom(obj)
{
	if(!obj) return false;//��������?null����ʣ


	local state = obj.sq_GetState();//��������������ݷ?����ݻܨ��state


	if(state == STATE_STAND)//��������������ء
		return true;//����?

	if(state == STATE_ATTACK)//��������������̪
	{
		return obj.sq_IsCommandEnable(SKILL_SWORDMAN_SLASHOFBOOM); // 
	}


	return true;//����?
}

// ���죺�������state ������������������������
function onSetState_swordman_slashofboom(obj, state, datas, isResetTimer)
{
	if(!obj) return;//��������?null������

	local SubState = obj.sq_GetVectorData(datas, 0);//�����0��?
	obj.setSkillSubState(SubState);//��������

	obj.sq_StopMove();//����������

	switch(SubState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SWORDMAN_SLASHOFBOOM_READY);//���������ۯani
			break;
		case 1:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SWORDMAN_SLASHOFBOOM_ATTACK);//���������ۯani

			if(obj.sq_IsMyControlObject())
			{
				local skill_level = sq_GetSkillLevel(obj, SKILL_SWORDMAN_SLASHOFBOOM);//������������

				//���������������
				obj.sq_StartWrite();
				obj.sq_WriteDword(SKILL_SWORDMAN_SLASHOFBOOM);//����������������������
				obj.sq_WriteDword(sq_GetLevelData(obj, SKILL_SWORDMAN_SLASHOFBOOM, 0, skill_level));//�������
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_SLASHOFBOOM, STATE_SWORDMAN_SLASHOFBOOM, 1, 1.0));//��̪߿��
				obj.sq_SendCreatePassiveObjectPacket(24370, 0, 170, 0, 0);//��������

				sq_SetMyShake(obj, 5, 300);//���ѣ�ί۰���
			}
			break;
		case 2:
			obj.sq_SetCurrentAnimation(196);//���������ۯani

			if(obj.sq_IsMyControlObject())
			{
			obj.sq_StartWrite();
			obj.sq_WriteDword(103);
			obj.sq_SendCreatePassiveObjectPacket(24398, 0, 170, 0, 0);
			}
			break;
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
							  SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);//�������������������?100%%������������̪������ʥ������ani��������
}

//���죺̿���ۯani��
function onEndCurrentAni_swordman_slashofboom(obj)
{
	if(!obj) return;//��������?null������
	if(!obj.sq_IsMyControlObject()) return;

	local SubState = obj.getSkillSubState();//������������������

	switch(SubState)
	{
		case 0:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_AddSetStatePacket(STATE_SWORDMAN_SLASHOFBOOM, STATE_PRIORITY_USER, true);
			break;
		case 1:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(2);
			obj.sq_AddSetStatePacket(STATE_SWORDMAN_SLASHOFBOOM, STATE_PRIORITY_USER, true);
			break;
		case 2:
			//̿�֣��ۯ��ء
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
			break;
	}
}








//���죺����ʫ������������ ��?ʦ������������
function checkExecutableSkill_fighter_chaindestruction(obj)
{
	if(!obj) return false;//������?null������ʣ

	local isUse = obj.sq_IsUseSkill(SKILL_FIGHTER_CHAINDESTRUCTION);//������ʦ����������� ��������?������

	if(isUse)//������ݻܨ��isUse??
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1); // subState
		obj.sq_AddSetStatePacket(STATE_FIGHTER_CHAINDESTRUCTION, STATE_PRIORITY_USER, true);//ۡ������
		return true;//����?
	}

	return false;//�����߾��������������ʣ
}

//���죺��?����?������
function checkCommandEnable_fighter_chaindestruction(obj)
{
	if(!obj) return false;//��������?null����ʣ

	local state = obj.sq_GetState();//��������������ݷ?����ݻܨ��state

	if(state == STATE_STAND)//������������ء��ԯ�
		return true;//����?

	if(state == STATE_ATTACK)//��������������̪
	{
		return obj.sq_IsCommandEnable(SKILL_FIGHTER_CHAINDESTRUCTION); // 
	}


	return true;//����?
}

// ���죺�������state ������������������������
function onSetState_fighter_chaindestruction(obj, state, datas, isResetTimer)
{
	if(!obj) return;//��������?null������

	obj.sq_StopMove();//����������
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);//�������������������?100%%������������̪������ʥ������ani��������

	local subState = obj.sq_GetVectorData(datas, 0);//������Φ�����0��?
	obj.setSkillSubState(subState);//����������������

	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_FIGHTER_CHAINDESTRUCTION01_NEW);//ani
			obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_FIGHTER_CHAINDESTRUCTIONNEW_1);//atk
			obj.sq_SetCurrentAttackBonusRate(obj.sq_GetBonusRateWithPassive(SKILL_FIGHTER_CHAINDESTRUCTION, STATE_FIGHTER_CHAINDESTRUCTION, 0, 1.0));//������߿��

			break;
		case 1:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_FIGHTER_CHAINDESTRUCTION02_NEW);//ani
			obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_FIGHTER_CHAINDESTRUCTIONNEW_2);//atk
			obj.sq_SetCurrentAttackBonusRate(obj.sq_GetBonusRateWithPassive(SKILL_FIGHTER_CHAINDESTRUCTION, STATE_FIGHTER_CHAINDESTRUCTION, 1, 1.0));//������߿��




			if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL) && obj.getDirection() == ENUM_DIRECTION_RIGHT
			   || sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL) && obj.getDirection() == ENUM_DIRECTION_LEFT)
			{
				obj.sq_SetStaticMoveInfo(0, 600, 600, false);
				obj.sq_SetMoveDirection(obj.getDirection(), ENUM_DIRECTION_NEUTRAL);//������
				obj.getVar().setBool(1, true);//����
			}
			else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL) && obj.getDirection() == ENUM_DIRECTION_LEFT
					|| sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL) && obj.getDirection() == ENUM_DIRECTION_RIGHT)
			{
				obj.sq_SetStaticMoveInfo(0, 0, 0, false);
				obj.sq_SetMoveDirection(obj.getDirection(), ENUM_DIRECTION_NEUTRAL);//������
				obj.getVar().setBool(1, false);//������
			}
			else
			{
				obj.sq_SetStaticMoveInfo(0, 300, 300, false);
				obj.sq_SetMoveDirection(obj.getDirection(), ENUM_DIRECTION_NEUTRAL);//������
				obj.getVar().setBool(1, true);//����
			}

			sq_SetZVelocity(obj, 50, 50);//z������
			break;
		case 2:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_FIGHTER_CHAINDESTRUCTION03_NEW);//ani

			if(obj.getVar().getBool(1) == true)//������������
			{
				obj.sq_SetStaticMoveInfo(0, 100, 100, false);
				obj.sq_SetMoveDirection(obj.getDirection(), ENUM_DIRECTION_NEUTRAL);//������
			}

			//��ժ
			obj.getVar().clear_vector();//?�
			obj.getVar().push_vector(obj.getZPos());//ʥ��
			break;
	}

}



function onKeyFrameFlag_fighter_chaindestruction(obj, flagIndex)
{
	if(!obj) return false;

	local subState = obj.getSkillSubState();//������������������
	if(subState == 1)
	{
		switch(flagIndex)
		{
			case 1:
				obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_FIGHTER_CHAINDESTRUCTIONNEW_3);//atk
				obj.sq_SetCurrentAttackBonusRate(obj.sq_GetBonusRateWithPassive(SKILL_FIGHTER_CHAINDESTRUCTION, STATE_FIGHTER_CHAINDESTRUCTION, 2, 1.0));//������߿��
				break;
			case 2:
				obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_FIGHTER_CHAINDESTRUCTIONNEW_FINISH);//atk
				obj.sq_SetCurrentAttackBonusRate(obj.sq_GetBonusRateWithPassive(SKILL_FIGHTER_CHAINDESTRUCTION, STATE_FIGHTER_CHAINDESTRUCTION, 3, 1.0));//������߿��
				break;
			case 3:
				obj.sq_StartWrite();
				obj.sq_WriteDword(108);
				obj.sq_SendCreatePassiveObjectPacket(24333, 0, 91, 0, 70);
				break;
		}
	}

	return true;
}

function onProc_fighter_chaindestruction(obj)
{
	if(!obj) return;

	local subState = obj.getSkillSubState();//������������������
	switch(subState)
	{
		case 2:
			if(obj.getVar().size_vector() <= 0)return;

			local pAni = obj.getCurrentAnimation();//����ani
			local currentT = sq_GetCurrentTime(pAni);//��������ani����
			local fireT = pAni.getDelaySum(0, 1);//������

			local dstZ = sq_GetUniformVelocity(obj.getVar().get_vector(0), 0, currentT, fireT);//���������������������?��?����ͪߩ
			sq_setCurrentAxisPos(obj, 2, dstZ);//��������z���
			if(currentT >= fireT)
				obj.getVar().clear_vector();//?�
			break;
	}
}

//���죺̿���ۯani��
function onEndCurrentAni_fighter_chaindestruction(obj)
{
	if(!obj) return;
	if(!obj.sq_IsMyControlObject())return;

	local subState = obj.getSkillSubState();//������������������
	if(subState != 2)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(subState + 1); // subState
		obj.sq_AddSetStatePacket(STATE_FIGHTER_CHAINDESTRUCTION, STATE_PRIORITY_USER, true);//ۡ������

	}
	else if(subState == 2)//̿��
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);//��ʥ������������У�����?��ء����
}


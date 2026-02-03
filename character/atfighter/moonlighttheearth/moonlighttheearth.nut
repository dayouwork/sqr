



//���죺����ʫ������������ ��?ʦ������������
function checkExecutableSkill_atfighter_moonlighttheearth(obj)
{
	if(!obj) return false;//������?null������ʣ

	local isUse = obj.sq_IsUseSkill(SKILL_ATFIGHTER_MOONLIGHTTHEEARTH);//������ʦ����������� ��������?������

	if(isUse)//������ݻܨ��isUse??
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0); // substate
		obj.sq_AddSetStatePacket(STATE_ATFIGHTER_MOONLIGHTTHEEARTH, STATE_PRIORITY_USER, true);//ۡ������
		return true;//����?
	}

	return false;//�����߾��������������ʣ
}

//���죺��?����?������
function checkCommandEnable_atfighter_moonlighttheearth(obj)
{
	if(!obj) return false;//��������?null����ʣ

	local state = obj.sq_GetState();//��������������ݷ?����ݻܨ��state

	if(state == STATE_STAND)//������������ء��ԯ�
		return true;//����?

	if(state == STATE_ATTACK)//��������������̪
	{
		return obj.sq_IsCommandEnable(SKILL_ATFIGHTER_MOONLIGHTTHEEARTH); // 
	}


	return true;//����?
}

// ���죺�������state ������������������������
function onSetState_atfighter_moonlighttheearth(obj, state, datas, isResetTimer)
{
	if(!obj) return;//��������?null������

	local subState = obj.sq_GetVectorData(datas, 0);//������Φ�����0��?
	obj.setSkillSubState(subState);//����������������

	switch(subState)
	{
		case 0:
			obj.sq_StopMove();//����������

			obj.sq_SetCurrentAnimation(CUSTOM_ANI_ATFIGHTER_MOONLIGHTTHEEARTH_BODY_START);

			obj.sq_PlaySound("MF_MOONLIGHT_EARTH");//��ۯ����
			break;
		case 1:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_ATFIGHTER_MOONLIGHTTHEEARTH_BODY_LOOP);
			obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_ATFIGHTER_MOONLIGHTTHEEARTH);

			local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_ATFIGHTER_MOONLIGHTTHEEARTH, state, 2, 1.0);//��ӫ��̪��̪��
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);//����ڪ������������̪��

			local skill_level = sq_GetSkillLevel(obj, SKILL_ATFIGHTER_MOONLIGHTTHEEARTH);//��������
			local time = obj.sq_GetLevelData(SKILL_ATFIGHTER_MOONLIGHTTHEEARTH, 0, skill_level);//���������������
			local atkCount = obj.sq_GetLevelData(SKILL_ATFIGHTER_MOONLIGHTTHEEARTH, 1, skill_level);//����������ӫ��̪��

			obj.getVar().clear_timer_vector();
			obj.getVar().push_timer_vector();
			local t = obj.getVar().get_timer_vector(0);
			t.setParameter(time / atkCount, atkCount);//��̪��̰ �����
			t.setEventOnStart(true);//���������ۡ
			t.resetInstant(0);//����

			break;
		case 2:
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_ATFIGHTER_MOONLIGHTTHEEARTH_BODY_END);
			if(sq_GetSkillLevel(obj, 237) > 0 && CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atfighter/nenmaster2nd/ap_spiralgaleforce.nut") == true)
			{
			obj.sq_StartWrite();
			obj.sq_WriteDword(515);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 0, 0, 50);
			}
			break;
	}

	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);//������
}

//���죺̿���ۯani��
function onEndCurrentAni_atfighter_moonlighttheearth(obj)
{
	if(!obj) return;
	if(!obj.sq_IsMyControlObject()) return;

	local subState = obj.getSkillSubState();//������������������
	if(subState != 2)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(subState + 1); // substate
		obj.sq_AddSetStatePacket(STATE_ATFIGHTER_MOONLIGHTTHEEARTH, STATE_PRIORITY_USER, true);//ۡ������
	}
	else
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);//��ʥ������������У�����?��ء����
}

//��������������Ө��������
function onProcCon_atfighter_moonlighttheearth(obj)
{
	if(!obj) return;

	local subState = obj.getSkillSubState();//������������������
	if(subState == 1)
	{
		local t = obj.getVar().get_timer_vector(0);//�������
		if(!t) return;//?ʣ����

		if(t.isOnEvent(obj.sq_GetStateTimer()) == true)//������ӹ
		{
			local xPos = obj.getXPos();//����x���
			local yPos = obj.getYPos();//����y���
			local zPos = obj.getZPos();//����z���
			local xDistance = 300;//x����
			local yDistance = 130;//y����
			local zDistance = 300;//z����
			local objectManager = obj.getObjectManager();//����η����
			local objectcount = objectManager.getCollisionObjectNumber();//����η�����������

			for(local i = 0; i < objectcount; i++)
			{
				local object = objectManager.getCollisionObject(i);//�������׾����
				if(!obj.isEnemy(object) || !object || !object.isInDamagableState(obj)) continue;//������̪����

				if(sq_Abs(xPos - sq_GetXPos(object)) > xDistance
				   || sq_Abs(yPos - sq_GetYPos(object)) > yDistance
				   || sq_Abs(zPos - sq_GetZPos(object)) > zDistance) continue;//x y z���� ����������������Ү��ͩ������

				local activeObj = sq_GetCNRDObjectToActiveObject(object);//�?����׾����
				if(activeObj)
				{
					if(!activeObj.isDead())
						sq_SendHitObjectPacket(obj, object, 0, 0, sq_GetHeightObject(object) / 2);//����ۡ����̪
				}
				else if(object.isObjectType(OBJECTTYPE_PASSIVE))
					sq_SendHitObjectPacket(obj, object, 0, 0, sq_GetHeightObject(object) / 2);//����ۡ����̪
			}
			sq_SetMyShake(obj, 3, t.getEventTerm());//����
		}

		if(t.isEnd())//���������� ��������������
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(subState + 1); // substate
			obj.sq_AddSetStatePacket(STATE_ATFIGHTER_MOONLIGHTTHEEARTH, STATE_PRIORITY_USER, true);//ۡ������
		}
	}
}



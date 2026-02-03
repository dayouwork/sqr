

//���죺����ʫ������������ ��?ʦ������������
function checkExecutableSkill_swordman_bladephantomex(obj)
{
	if(!obj) return false;//������?null������ʣ

	local maxZPos = sq_GetIntData(obj, SKILL_SWORDMAN_BLADEPHANTOMEX, 2);//�����ۯ����������
	if(obj.getZPos() > maxZPos)//���������������������ʣ
		return false;

	local isUse = obj.sq_IsUseSkill(SKILL_SWORDMAN_BLADEPHANTOMEX);//������������SKILL_SWORDMAN_BLADEPHANTOMEX����?ݷ?����ݻܨ��isUse
	if(isUse)//������ݻܨ��isUse??
	{
		//����?
		obj.sq_IntVectClear();
		if(obj.sq_GetState() == STATE_JUMP && obj.getZPos() > 0)//�������?ԯ� ?���������0
			obj.sq_IntVectPush(1); // substate
		else
			obj.sq_IntVectPush(3); // substate
		obj.sq_AddSetStatePacket(STATE_SWORDMAN_BLADEPHANTOMEX, STATE_PRIORITY_USER, true);//����������
		return true;//����?
	}

	return false;//�����߾��������������ʣ
}

//���죺��?����?������
function checkCommandEnable_swordman_bladephantomex(obj)
{
	if(!obj) return false;//��������?null����ʣ

	local state = obj.sq_GetState();//��������������ݷ?����ݻܨ��state

	if(state == STATE_STAND || state == STATE_JUMP)//������������ء��ԯ�
		return true;//����?

	if(state == STATE_ATTACK)//��������������̪
	{
		return obj.sq_IsCommandEnable(SKILL_SWORDMAN_BLADEPHANTOMEX); // 
	}


	return true;//����?
}

// ���죺�������state ������������������������
function onSetState_swordman_bladephantomex(obj, state, datas, isResetTimer)
{
	if(!obj) return;//��������?null������

	local SubState = obj.sq_GetVectorData(datas, 0);//�����0��?
	obj.setSkillSubState(SubState);//��������

	obj.sq_StopMove();//����������
	obj.sq_ZStop();//�����ժ

	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
							  SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);//�������������������?100%%������������̪������ʥ������ani��������

	switch(SubState)
	{
		case 0://��������
			obj.sq_PlaySound("SM_BLADE_PHANTOM_01");//��ۯ���
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SWORDMAN_BLADEPHANTOMEX_CAST_BODY);//����ani

			//����?������ani
			sq_CreateDrawOnlyObject(obj, "character/swordman/effect/animation/bladephantomex/bladephantomex_cast_floor.ani", ENUM_DRAWLAYER_BOTTOM, true);
			break;
		case 1://ԯ�����
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SWORDMAN_BLADEPHANTOMEX_JUMP_BODY);//ԯ�ani

			RemoveAllFlash(obj);//�������ߢ���?����

			local moveX = obj.sq_GetVectorData(datas, 1);//����۰�������
			if(moveX != -1)
			{
				//�����������
				sq_CreateDrawOnlyObject(obj, "character/swordman/effect/animation/bladephantomex/bladephantomex_jump_dust.ani", ENUM_DRAWLAYER_NORMAL, true);

				local xPos = obj.getXPos();//����x���
				local yPos = obj.getYPos();//����y���
				local direction = obj.getDirection();//۰��
				local dstX = obj.sq_findNearLinearMovableXPos(
					sq_GetDistancePos(xPos, obj.getDirection(), moveX), yPos, xPos, yPos, 10);//��?����ʦ������x���

				local moveZ = sq_GetIntData(obj, SKILL_SWORDMAN_BLADEPHANTOMEX, 0);//ԯ�����
				local radian = sq_ToRadian(
					sq_ToDegree(
					sq_Atan2(sq_Abs(xPos - dstX).tofloat(), moveZ.tofloat())
				)
				);//���������?����


				//����۰������
				local ani = sq_CreateAnimation("", "character/swordman/effect/animation/bladephantomex/bladephantomex_jump_pass01.ani");
				ani.addLayerAnimation(1, sq_CreateAnimation("", "character/swordman/effect/animation/bladephantomex/bladephantomex_jump_pass02.ani"), true);//��ʥ��ani
				local pooledObj = sq_CreatePooledObject(ani, true);
				pooledObj.setCurrentPos(xPos, yPos, obj.getZPos());//�������
				sq_SetCurrentDirection(pooledObj, direction);//����۰��
				pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);//��������
				sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);//��ʥani����

				if(moveX != 0)
				{
					if(moveX < 0) radian /= -1;//��۰���
					sq_SetCustomRotate(pooledObj, radian / -1);//��?������������
				}

				sq_setCurrentAxisPos(obj, 0, dstX);//x�������
				sq_setCurrentAxisPos(obj, 2, moveZ);//z�������

				obj.getVar().clear_vector();//?�
				obj.getVar().push_vector(xPos);//���x���
			}

			//�����������������
			sq_CreateDrawOnlyObject(obj, "character/swordman/effect/animation/bladephantomex/bladephantomex_jump_phantom05.ani", ENUM_DRAWLAYER_NORMAL, true);
			break;
		case 2://��̪����
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_SWORDMAN_BLADEPHANTOMEX_SLASH_BODY);//��̪ani

			obj.sq_PlaySound("SM_BLADE_PHANTOM_02");//��ۯ���

			break;
		case 3://��������
			obj.sq_PlaySound("SM_BLADE_PHANTOM_01");//��ۯ���
			obj.sq_SetCurrentAnimation(197);//����ani
			sq_CreateDrawOnlyObject(obj, "character/swordman/effect/animation/bladephantomex/bladephantomex_cast_floor.ani", ENUM_DRAWLAYER_BOTTOM, true);

			break;
		case 4://��̪����
			obj.sq_SetCurrentAnimation(198);//��̪ani
			obj.sq_PlaySound("SM_BLADE_PHANTOM_02");//��ۯ���
			break;
	}

}

//���죺��� μ�� �� ����
function onKeyFrameFlag_swordman_bladephantomex(obj, flagIndex)
{
	if(!obj) return false;

	local SubState = obj.getSkillSubState();//������������������
	switch(SubState)
	{
		case 2://��̪����
			if(flagIndex == 1)
			{
				local skill_level = sq_GetSkillLevel(obj, SKILL_SWORDMAN_BLADEPHANTOMEX);//��������
				local sizeRate = obj.sq_GetLevelData(SKILL_SWORDMAN_BLADEPHANTOMEX, 0, skill_level);//��̪�������

				if(obj.sq_IsMyControlObject())
				{
					//����������
					obj.sq_StartWrite();
					obj.sq_WriteDword(SKILL_SWORDMAN_BLADEPHANTOMEX);//����������������������
					obj.sq_WriteDword(sizeRate);//��̪�������
					obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_BLADEPHANTOMEX, STATE_SWORDMAN_BLADEPHANTOMEX, 1, 1.0));//��̪��̪��
					obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_BLADEPHANTOMEX, STATE_SWORDMAN_BLADEPHANTOMEX, 2, 1.0));//������̪��̪��
					sq_SendCreatePassiveObjectPacketPos(obj, 24370, 0, obj.getXPos(), obj.getYPos(), 0);
				}

				//�������֮��
				local sizeRate = sizeRate.tofloat() / 100.0;//�����������
				local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bladephantomex/bladephantomex_crack_floor_main.ani");//Ӥ��ani
				ani.setImageRateFromOriginal(sizeRate, sizeRate);//��ʥani�������
				ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥalsݾʥani�������
				local pooledObj = sq_CreatePooledObject(ani, true);//�������
				pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), 0);//�������
				pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);//�����������
				sq_SetCurrentDirection(pooledObj, obj.getDirection());//����۰��
				sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);//��ʥ����
			}
			break;
		case 4://��̪����
			if(flagIndex == 1)
			{
				local skill_level = sq_GetSkillLevel(obj, SKILL_SWORDMAN_BLADEPHANTOMEX);//��������
				local sizeRate = obj.sq_GetLevelData(SKILL_SWORDMAN_BLADEPHANTOMEX, 0, skill_level);//��̪�������

				if(obj.sq_IsMyControlObject())
				{
					//����������
					obj.sq_StartWrite();
					obj.sq_WriteDword(SKILL_SWORDMAN_BLADEPHANTOMEX);//����������������������
					obj.sq_WriteDword(sizeRate);//��̪�������
					obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_BLADEPHANTOMEX, STATE_SWORDMAN_BLADEPHANTOMEX, 1, 1.0));//��̪��̪��
					obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_BLADEPHANTOMEX, STATE_SWORDMAN_BLADEPHANTOMEX, 2, 1.0));//������̪��̪��
					sq_SendCreatePassiveObjectPacketPos(obj, 24370, 0, obj.getXPos(), obj.getYPos(), 0);
				}

				//�������֮��
				local sizeRate = sizeRate.tofloat() / 100.0;//�����������
				local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bladephantomex/bladephantomex_crack_floor_main.ani");//Ӥ��ani
				ani.setImageRateFromOriginal(sizeRate, sizeRate);//��ʥani�������
				ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥalsݾʥani�������
				local pooledObj = sq_CreatePooledObject(ani, true);//�������
				pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), 0);//�������
				pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);//�����������
				sq_SetCurrentDirection(pooledObj, obj.getDirection());//����۰��
				sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);//��ʥ����
			}
			break;
	}

	return true;
}

//���죺̿���ۯani��
function onEndCurrentAni_swordman_bladephantomex(obj)
{
	if(!obj) return;
	if(!obj.sq_IsMyControlObject())return;

	local SubState = obj.getSkillSubState();//������������������
	switch(SubState)
	{
		case 0://��������
			obj.sq_IntVectClear();//?�
			obj.sq_IntVectPush(1);//ʥ��

			//������������
			local moveX = 0;//����۰ԯ�����

			//��۰
			if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL) && obj.getDirection() == ENUM_DIRECTION_LEFT
			   || sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL) && obj.getDirection() == ENUM_DIRECTION_RIGHT)
				moveX = sq_GetIntData(obj, SKILL_SWORDMAN_BLADEPHANTOMEX, 1);//����۰ԯ�����
			//��۰
			else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL) && obj.getDirection() == ENUM_DIRECTION_RIGHT
					|| sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL) && obj.getDirection() == ENUM_DIRECTION_LEFT)
				moveX = sq_GetIntData(obj, SKILL_SWORDMAN_BLADEPHANTOMEX, 1) / -1;//����۰ԯ�����


			obj.sq_IntVectPush(moveX); // ����۰ԯ�����
			obj.sq_AddSetStatePacket(STATE_SWORDMAN_BLADEPHANTOMEX, STATE_PRIORITY_USER, true);//ۡ����������ӹ��onSetState ���
			break;
		case 1://ԯ�����
			obj.sq_IntVectClear();//?�
			obj.sq_IntVectPush(2);//ʥ��
			obj.sq_AddSetStatePacket(STATE_SWORDMAN_BLADEPHANTOMEX, STATE_PRIORITY_USER, true);//ۡ����������ӹ��onSetState ���
			break;
		case 2://��̪����
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_IntVectPush(0);
			obj.sq_IntVectPush(0);
			obj.sq_AddSetStatePacket(STATE_JUMP, STATE_PRIORITY_USER, true);//̿����̪ۡ��ԯ�����;��ڪ�������ժ
			break;
		case 3://��������
			obj.sq_IntVectClear();//?�
			obj.sq_IntVectPush(4);//ʥ��
			obj.sq_AddSetStatePacket(STATE_SWORDMAN_BLADEPHANTOMEX, STATE_PRIORITY_USER, true);//ۡ����������ӹ��onSetState ���
			break;
		case 4:
			//̿�֣��ۯ��ء
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
			break;
	}
}




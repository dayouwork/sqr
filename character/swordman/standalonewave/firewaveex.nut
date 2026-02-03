


//事件：當?��??�下?�?�鍵??檢查??��行�??�文�?
function checkExecutableSkill_FireWaveEx(obj)
{
	if(!obj) return false;//?�對象為null?�返?�假

	local isUse = obj.sq_IsUseSkill(99);//??��?�的?�?�SKILL_SWORDMAN_BLOODRIVEN返回?�賦?�給局?�變?�isUse

	if(isUse)//如果局?�變?�isUse?�真
	{


				obj.sq_IntVectClear();
				obj.sq_IntVectPush(0); // substate
				obj.sq_AddSetStatePacket(251, STATE_PRIORITY_USER, true);//?�送地?�攻?��???



		return true;//返回??
	}

	return false;//如果以上?�行失敗?�返?�假
}


//事件：檢?�命令啟??
function checkCommandEnable_FireWaveEx(obj)
{
	if(!obj) return false;//如果對象?�null返回??

	local state = obj.sq_GetState();//得到對象?��??�賦?�給局?�變?�state

	if(state == STATE_STAND)//如果?�?�等於站�?
		return true;//返回??

	if(state == STATE_ATTACK)//如果?�?�等於攻??
	{
		return obj.sq_IsCommandEnable(99); // 
	}

	return true;//返回??
}


// 事件：開始設置state ?�下?�?�鍵?�會第�??�入此處
function onSetState_FireWaveEx(obj, state, datas, isResetTimer)
{
	if(!obj) return;//如果對象?�null?�返??

	local SubState = obj.sq_GetVectorData(datas, 0);//得到�??��?
	obj.setSkillSubState(SubState);//�?��?�??
	obj.sq_StopMove();//對象?��?移動
	switch(SubState)
	{

			

			case 0:
					//obj.sq_SetCurrentAnimation(125);//??�?
					obj.sq_SetCurrentAnimation(174);//二覺
					obj.getVar("FireWaveEx").setBool(0, false);
			break;



	}
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);	//?�到?�擊?�度影響
}



function onKeyFrameFlag_FireWaveEx(obj, flagIndex)
{
        if (!obj) return false;

		if(flagIndex == 10001)
		{
			if(!obj.getVar("FireWaveEx").getBool(0))
			{
				obj.getVar("FireWaveEx").setBool(0, true);
				local ExProbaBility = obj.sq_GetLevelData(99, 3,  sq_GetSkillLevel(obj, 99));//?�率
				local ExLeve = obj.sq_GetLevelData(99, 4,  sq_GetSkillLevel(obj, 99));//等級
				local ExTime = obj.sq_GetLevelData(99, 5,  sq_GetSkillLevel(obj, 99));//?�間
				local ExattackBonusRate = obj.sq_GetLevelData(99, 6,  sq_GetSkillLevel(obj, 99));//傷�?
				obj.sq_StartWrite();
				obj.sq_WriteDword(99);
				obj.sq_WriteDword(obj.sq_GetPowerWithPassive(99, -1, 0, -1, 0.5));//?�擊??
				obj.sq_WriteDword(obj.sq_GetPowerWithPassive(99, -1, 1, -1, 1.4));//?�炸?�擊??
				obj.sq_WriteDword(obj.sq_GetIntData(99, 1));//?�續?�間
				obj.sq_WriteDword(obj.sq_GetIntData(99, 2));//?�隔
				obj.sq_WriteDword(ExProbaBility);//?�率
				obj.sq_WriteDword(ExLeve);//等級
				obj.sq_WriteDword(ExTime);//?�間
				obj.sq_WriteDword(ExattackBonusRate);//傷�?
				obj.sq_SendCreatePassiveObjectPacket(24321, 0, 200, 0, 0);//?�建?�效
			}
		}

        return true;
		
		
}



//事件：結?�施?�ani??
function onEndCurrentAni_FireWaveEx(obj)
{
	if(!obj) return;//如果對象?�null?�返??
	if(!obj.sq_IsMyControlObject()) return;
	local subState = obj.getSkillSubState();//得到?�?�使?�的?�??
	switch(subState)
	{

		case 0:

				obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);//?�送站�?
		break;
		

	}


}






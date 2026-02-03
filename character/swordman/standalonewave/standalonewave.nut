


//事件：當?��??�下?�?�鍵??檢查??��行�??�文�?
function checkExecutableSkill_StandAloneWave(obj)
{
	if(!obj) return false;//?�對象為null?�返?�假

	local isUse = obj.sq_IsUseSkill(62);//??��?�的?�?�SKILL_SWORDMAN_BLOODRIVEN返回?�賦?�給局?�變?�isUse

	if(isUse)//如果局?�變?�isUse?�真
	{


				obj.sq_IntVectClear();
				obj.sq_IntVectPush(0); // substate
				obj.sq_AddSetStatePacket(250, STATE_PRIORITY_USER, true);//?�送地?�攻?��???



		return true;//返回??
	}

	return false;//如果以上?�行失敗?�返?�假
}


//事件：檢?�命令啟??
function checkCommandEnable_StandAloneWave(obj)
{
	if(!obj) return false;//如果對象?�null返回??

	local state = obj.sq_GetState();//得到對象?��??�賦?�給局?�變?�state

	if(state == STATE_STAND)//如果?�?�等於站�?
		return true;//返回??

	if(state == STATE_ATTACK)//如果?�?�等於攻??
	{
		return obj.sq_IsCommandEnable(62); // 
	}

	return true;//返回??
}


// 事件：開始設置state ?�下?�?�鍵?�會第�??�入此處
function onSetState_StandAloneWave(obj, state, datas, isResetTimer)
{
	if(!obj) return;//如果對象?�null?�返??

	local SubState = obj.sq_GetVectorData(datas, 0);//得到�??��?
	obj.setSkillSubState(SubState);//�?��?�??
	obj.sq_StopMove();//對象?��?移動
	switch(SubState)
	{

			

			case 0:
							obj.sq_SetCurrentAnimation(CUSTOM_ANI_StandAloneWaveNewStart_Body);
							local x = obj.getXPos();//x
							local y = obj.getYPos();//y
							local z = obj.getZPos();//z
							obj.sq_StartWrite();
							obj.sq_WriteDword(62);
							obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(62, -1, 1, 2.0));//?�擊??
							obj.sq_WriteDword(obj.sq_GetIntData(62, 16));//?�續?�間
							//obj.sq_SendCreatePassiveObjectPacket(24321, 0, 200, 0, 50);//?�建?�效
							local dstX = sq_GetDistancePos(x, obj.getDirection(), 200);//?�據?�向得到?�標
							sq_SendCreatePassiveObjectPacketPos(obj, 24321, 0, dstX, y, z+60);
			break;

			case 1:

							obj.sq_SetCurrentAnimation(CUSTOM_ANI_StandAloneWaveNewLoop_Body);

			break;
			
			case 2:
							obj.sq_SetCurrentAnimation(CUSTOM_ANI_StandAloneWaveNewEnd_Body);
			break;

	}
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);	//?�到?�擊?�度影響
}






//事件：結?�施?�ani??
function onEndCurrentAni_StandAloneWave(obj)
{
	if(!obj) return;//如果對象?�null?�返??
	if(!obj.sq_IsMyControlObject()) return;
	local subState = obj.getSkillSubState();//得到?�?�使?�的?�??
	switch(subState)
	{
		case 0:
				obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);//?�送站�?
		break;
		case 1:
				obj.sq_IntVectClear();//清除
				obj.sq_IntVectPush(subState + 1);//?�入
				obj.sq_AddSetStatePacket(250, STATE_PRIORITY_USER, true);//?�送�???
		break;
		case 2:

				obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);//?�送站�?
		break;
		

	}


}






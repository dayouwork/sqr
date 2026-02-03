


//事件：當?��??�下?�?�鍵??檢查??��行�??�文�?
function checkExecutableSkill_WaveSpinArea(obj)
{
	if(!obj) return false;//?�對象為null?�返?�假

	local isUse = obj.sq_IsUseSkill(74);//??��?�的?�?�SKILL_SWORDMAN_BLOODRIVEN返回?�賦?�給局?�變?�isUse

	if(isUse)//如果局?�變?�isUse?�真
	{

				obj.getVar("WaveSpinArea").setInt(0, 0);
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(0); // substate
				obj.sq_AddSetStatePacket(252, STATE_PRIORITY_USER, true);//?�送地?�攻?��???



		return true;//返回??
	}

	return false;//如果以上?�行失敗?�返?�假
}


//事件：檢?�命令啟??
function checkCommandEnable_WaveSpinArea(obj)
{
	if(!obj) return false;//如果對象?�null返回??

	local state = obj.sq_GetState();//得到對象?��??�賦?�給局?�變?�state

	if(state == STATE_STAND)//如果?�?�等於站�?
		return true;//返回??

	if(state == STATE_ATTACK)//如果?�?�等於攻??
	{
		return obj.sq_IsCommandEnable(74); // 
	}

	return true;//返回??
}


// 事件：開始設置state ?�下?�?�鍵?�會第�??�入此處
function onSetState_WaveSpinArea(obj, state, datas, isResetTimer)
{
	if(!obj) return;//如果對象?�null?�返??

	obj.sq_StopMove();//對象?��?移動

					obj.sq_SetCurrentAnimation(CUSTOM_ANI_WaveSpinAreaBallBody_Start);
					obj.sq_PlaySound("WAVESPINAREA_E_CAST");
					
					obj.sq_StartWrite();
					obj.sq_WriteDword(74);
					obj.sq_WriteDword(obj.sq_GetPowerWithPassive(74, -1, 0, -1, 7.0));
					obj.sq_WriteDword(obj.sq_GetPowerWithPassive(74, -1, 1, -1, 7.0));
					obj.sq_WriteDword(obj.sq_GetIntData(74, 6));
					obj.sq_SendCreatePassiveObjectPacket(24321, 0, 200, 0, 0);//?�建?�效

}


function onTimeEvent_WaveSpinArea(obj, timeEventIndex, timeEventCount)
{	
      if(!obj) return true;
	if(timeEventIndex == 0)
	{
		local Incremental = obj.getVar("WaveSpinArea").getInt(0);//得到
		obj.sq_StartWrite();
		obj.sq_WriteDword(74);
		obj.sq_WriteDword(Incremental);
		obj.sq_SendCreatePassiveObjectPacket(24321, 0, 200, 0, 0);//?�建?�效
		obj.getVar("WaveSpinArea").setInt(0, Incremental+1);
	}
	
}



//事件：結?�施?�ani??
function onEndCurrentAni_WaveSpinArea(obj)
{

				obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);//?�送站�?

}





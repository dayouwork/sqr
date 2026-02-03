function checkExecutableSkill_atchelli(obj)
{
	if(!obj) return false;//Ó×ÓßßÚ?nullãÁÚ÷üŞÊ£

	local isUse = obj.sq_IsUseSkill(251);//ãÀÜúãÀÊ¦ì¤ŞÅéÄîÜĞüÒö ì»ÜôãÀî¤ÕÒ?ûäĞ×éÄ

	if(isUse)//åıÍıÏÑİ»Ü¨ÕáisUse??
	{
		local state = obj.getState();//ÊÇßäÓ×îñßÒ÷¾
		switch(state)
		{
			case 6:
			case 7:
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(1); // substate
				obj.sq_AddSetStatePacket(251, STATE_PRIORITY_USER, true);//Û¡áêßÒ÷¾
				obj.sq_PlaySound("R_FG_CHELLI");
				break;
			default:
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(0); // substate
				obj.sq_AddSetStatePacket(251, STATE_PRIORITY_USER, true);//Û¡áêßÒ÷¾
				obj.sq_PlaySound("R_FG_CHELLI");
				break;
		}
		return true;//Ú÷üŞ?
	}
	return false;//åıÍıì¤ß¾òûú¼ã÷ø¨öÎÚ÷üŞÊ£
}

function checkCommandEnable_atchelli(obj)
{
	if(!obj) return false;//åıÍıÓßßÚ?nullÚ÷üŞÊ£

	local state = obj.sq_GetState();//ÔğÓğÓßßÚîÜßÒ÷¾İ·?ĞåÏÑİ»Ü¨Õástate

	if(state == STATE_STAND)//åıÍıßÒ÷¾ãÀó×Ø¡ûäÔ¯å¸
		return true;//Ú÷üŞ?

	if(state == STATE_ATTACK)//åıÍıßÒ÷¾ÔõåÚÍôÌª
	{
		return obj.sq_IsCommandEnable(251); // 
	}


	return true;//Ú÷üŞ?
}


// ŞÀËì£ºËÒã·àâöÇstate äÎù»ĞüÒöËõãÁüåğ¯ìéòäìıó®ô¥
function onSetState_atchelli(obj, state, datas, isResetTimer)
{
	if(!obj) return;//åıÍıÓßßÚ?nullöÎÚ÷üŞ

	obj.sq_StopMove();//ÓßßÚïÎò­ì¹ÔÑ
	obj.sq_ZStop();//ïÎò­zì¹ÔÑ

	local subState = obj.sq_GetVectorData(datas, 0);//ÔğÓğîîÎ¦ÕÎîÜğ¯0ËÁ?
	obj.setSkillSubState(subState);//àâöÇÓ×îñĞüÒößÒ÷¾
	switch(subState)
	{
		case 0:
			obj.sq_SetCurrentAnimation(184);
			break;
		case 1:
			obj.sq_SetCurrentAnimation(185);
			break;
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);//ıŞÍôáÜ
}


function onKeyFrameFlag_atchelli(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		if (flagIndex == 0)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(218);
			obj.sq_SendCreatePassiveObjectPacket(24334, 0, 200, 0, 0);
		}
	}
	if(substate == 1)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(217);
			obj.sq_SendCreatePassiveObjectPacket(24334, 0, 100, 0, 10);
		}
	}
	return true;
}

//ŞÀËì£ºÌ¿áÖã¿Û¯aniãÁ
function onEndCurrentAni_atchelli(obj)
{
	if(!obj) return;
	if(!obj.sq_IsMyControlObject()) return;
	local subState = obj.getSkillSubState();//ÔğÓğÓ×îñĞüÒöŞÅéÄßÒ÷¾
	switch(subState)
	{
		case 0:
			obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);//ñòÊ¥àâöÇßÒ÷¾â¦ËàøĞ£¬àâöÇ?ó×Ø¡ßÒ÷¾
			break;
		case 1:
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_IntVectPush(0);
			obj.sq_IntVectPush(1);
			obj.sq_AddSetStatePacket(STATE_JUMP, STATE_PRIORITY_USER, true);
			break;
	}
}





//ŞÀËì£ºÓ×èÌÊ«äÎù»ĞüÒöËõãÁ Ëş?Ê¦òûú¼ĞüÒöÙşËì
function checkExecutableSkill_mage_avatar(obj)
{
	if(!obj) return false;//Ó×ÓßßÚ?nullãÁÚ÷üŞÊ£

	local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/mage/avatar/ap_avatar.nut");//ÔğÓğÓßßÚãóß¾îÜap
	if(appendage)//ğíî¤
	{
		//ÙÒêóã¿Û¯ğûĞ¿Ğü
		if(appendage.getVar("skill").getBool(0) == false)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1); // subType
			obj.sq_AddSetStatePacket(STATE_MAGE_AVATAR, STATE_PRIORITY_USER, true);//Û¡áêßÒ÷¾
			return true;
		}
		else//Úãñıì«Ìèã¿Û¯ÖõğûĞ¿ĞüÒö öÎÜôñ®ìòù¼ŞÀï×
			return false;
	}

	local isUse = obj.sq_IsUseSkill(SKILL_MAGE_AVATAR);//ãÀÜúãÀÊ¦ì¤ŞÅéÄîÜĞüÒö ì»ÜôãÀî¤ÕÒ?ûäĞ×éÄ
	if(isUse)//åıÍıÏÑİ»Ü¨ÕáisUse??
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut"))//ğíî¤ìéÊÆap
		{
			//Ü¨ãóÌ¿áÖßÒ÷¾ ß¢ğ¶Óüap î¢üŞÕÎ
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(0);//òÁïÈòäìıÌ¿áÖßÒ÷¾
			obj.sq_IntVectPush(0);//ä²òÁïÈîîîÜ?ÕÎ÷÷Ó¨éÄ?ËÁani
			obj.sq_AddSetStatePacket(32, STATE_PRIORITY_USER, true);
		}
		else
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(0); // subType
			obj.sq_AddSetStatePacket(STATE_MAGE_AVATAR, STATE_PRIORITY_USER, true);//Û¡áêßÒ÷¾
		}
		return true;//Ú÷üŞ?
	}

	return false;//åıÍıì¤ß¾òûú¼ã÷ø¨öÎÚ÷üŞÊ£
}

//ŞÀËì£ºËş?ãÀÜú?éÄĞüÒö
function checkCommandEnable_mage_avatar(obj)
{
	if(!obj) return false;//åıÍıÓßßÚ?nullÚ÷üŞÊ£

	local state = obj.sq_GetState();//ÔğÓğÓßßÚîÜßÒ÷¾İ·?ĞåÏÑİ»Ü¨Õástate

	if(state == STATE_STAND)//åıÍıßÒ÷¾ãÀó×Ø¡ûäÔ¯å¸
		return true;//Ú÷üŞ?

	if(state == STATE_ATTACK)//åıÍıßÒ÷¾ÔõåÚÍôÌª
	{
		return obj.sq_IsCommandEnable(SKILL_MAGE_AVATAR); // 
	}


	return true;//Ú÷üŞ?
}

// ŞÀËì£ºËÒã·àâöÇstate äÎù»ĞüÒöËõãÁüåğ¯ìéòäìıó®ô¥
function onSetState_mage_avatar(obj, state, datas, isResetTimer)
{
	if(!obj) return;//åıÍıÓßßÚ?nullöÎÚ÷üŞ

	obj.sq_StopMove();//ÓßßÚïÎò­ì¹ÔÑ

	local subState = obj.sq_GetVectorData(datas, 0);//ÔğÓğîîÎ¦ÕÎîÜğ¯0ËÁ?
	obj.setSkillSubState(subState);//àâöÇÓ×îñĞüÒößÒ÷¾

	switch(subState)
	{
		case 0://ôøã·ã¿Û¯
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_MAGE_AVATARREADYA_BODY);//Ü¨ãó
			obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_MAGE_AVATARCAST);//Ü¨ãóÍôÌª

			local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_MAGE_AVATAR, STATE_MAGE_AVATAR, 7, 1.0);//ŞÅÓùûùãóõúÌª÷îÍôÌªÕô
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);//àâöÇÛİİÂİïß¿úª

			break;
		case 1://Ì¿áÖöèÌª
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_MAGE_AVATARFINISH_BODY);//õÌı­ìéÌª
			break;
		case 2://ìéÊÆ ß¢ğ¶apı­ üåòäÕÎÓğîÏ×ê

			obj.sq_SetCurrentAnimation(CUSTOM_ANI_MAGE_AVATARREADYB_BODY);//Ü¨ãó
			obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_MAGE_AVATARCAST);//Ü¨ãóÍôÌª

			local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_MAGE_AVATAR, STATE_MAGE_AVATAR, 7, 1.0);//ŞÅÓùûùãóõúÌª÷îÍôÌªÕô
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);//àâöÇÛİİÂİïß¿úª

			obj.sq_PlaySound("WZ_AVATAR_READY");//÷ëÛ¯á¢ëå
			break;
	}

	//ÔğÓğáÜÓøáã
	local currentAni = obj.getCurrentAnimation();//Ó×îñani
	local currentDelay = currentAni.getDelaySum(false);//ÔğÓğÊ¥áÜîñîÜæÅãÁ

	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);//àâöÇğ¡÷¾áÜÓøãáãÓÙùìã?100%%£¬ĞÆËàÊÇßäÍôÌªáÜÓøñòÊ¥ßÒ÷¾îÜaniòûú¼áÜÓø
	local currentDelayH = currentAni.getDelaySum(false);//ÔğÓğÊ¥áÜı­îÜæÅãÁ
	local speedRate = currentDelay.tofloat() / currentDelayH.tofloat() * 100.0;//ÔğÓğáÜÓøİï

	switch(subState)
	{
		case 0:
		case 2:
			//óÜËïî¼öµÖ®ıİ
			local pooledObj = sq_CreateDrawOnlyObject(obj, "character/mage/effect/animation/avatar/avatarready_end_floor.ani", ENUM_DRAWLAYER_BOTTOM, true);
			if(pooledObj)
				(pooledObj.getCurrentAnimation()).setSpeedRate(speedRate + 15.0);//àâöÇáÜÓøİï
			break;
		case 1:

			if(obj.sq_IsMyControlObject())
			{
				local skill_level = sq_GetSkillLevel(obj, SKILL_MAGE_AVATAR);//ĞüÒöÔõĞä

				obj.sq_StartWrite();
				obj.sq_WriteDword(SKILL_MAGE_AVATAR);//ĞüÒöøºûÜîîôöĞå÷×éÄ÷åüù
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(71, 160, 8, 1.0));//óÖÌªÚª×âÙëĞïÍôÌªÕô
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(71, 160, 9, 1.0));//øïíÈÚª×âÙëĞïÍôÌªÕô
				obj.sq_WriteFloat(speedRate);//áÜÓøáã
				obj.sq_SendCreatePassiveObjectPacket(24372, 0, 0, 0, 0);//óÜËïóÖÌª
			}
			break;
	}
}

//ŞÀËì£ºËÒã· Î¼Ëõ ïÓ øöÑÀ aniÓğÓ¹key øöò¤ÔõåÚ1ãÁã¿Û¯÷åüù
function onKeyFrameFlag_mage_avatar(obj, flagIndex)
{
	if(!obj) return false;

	local subState = obj.getSkillSubState();//ÔğÓğÊÇßäŞÅéÄîÜßÒ÷¾
	switch(subState)
	{
		case 0:
			if(obj.sq_IsMyControlObject())
				if(flagIndex == 1)
					sq_flashScreen(obj, 120, 0, 120, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				else if(flagIndex == 2)
				{
					sq_SetMyShake(obj, 3, 160);
					sq_flashScreen(obj, 0, 0, 240, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				}
			break;
		case 1:
			if(flagIndex == 1)
				sq_flashScreen(obj, 0, 80, 80, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			else if(flagIndex == 2)
			{
				obj.sq_PlaySound("WZ_PRECENCIA_IKKITOUSEN_2");
				if(obj.sq_IsMyControlObject())
				{
					sq_SetMyShake(obj, 5, 240);
					sq_flashScreen(obj, 80, 0, 160, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				}
			}
			break;
		case 2:
			if(flagIndex == 1)
			{
				if(obj.sq_IsMyControlObject())
				{
					sq_SetShake(obj, 2, 120);
					sq_flashScreen(obj, 120, 0, 120, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				}
			}
			else if(flagIndex == 2)
			{
				obj.sq_PlaySound("WZ_AVATAR_CHANGE");
				if(obj.sq_IsMyControlObject())
				{
					sq_SetMyShake(obj, 3, 160);
					sq_flashScreen(obj, 0, 0, 240, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				}
			}
			break;
	}
	return true;
}

//ŞÀËì£ºÌ¿áÖã¿Û¯aniãÁ
function onEndCurrentAni_mage_avatar(obj)
{
	if(!obj) return;
	if(!obj.sq_IsMyControlObject()) return;

	local subState = obj.getSkillSubState();//ÔğÓğÊÇßäŞÅéÄîÜßÒ÷¾
	switch(subState)
	{
		case 0://ïáßÈì£ÊÆÜ¨ãó
		case 2://ìéÊÆß¢ğ¶apı­ îÜì£ÊÆÜ¨ãó

			//Û¡áêüùÍıøĞ,İ¾Ê¥ap
			sq_BinaryStartWrite();
			sq_BinaryWriteWord(1);//×¾úş
			sq_SendChangeSkillEffectPacket(obj, SKILL_MAGE_AVATAR);//Û¡áê
			break;
	}
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);//ñòÊ¥àâöÇßÒ÷¾â¦ËàøĞ£¬àâöÇ?ó×Ø¡ßÒ÷¾
}


//İ¾Ê¥ap
function onAppendApEff_qq506807329_mage_avatar(obj)
{
	if(!obj) return;

	local skill_level = sq_GetSkillLevel(obj, SKILL_MAGE_AVATAR);//ÔğÓğĞüÒöÔõĞä
	local validTime = sq_GetLevelData(obj, SKILL_MAGE_AVATAR, 0, skill_level);//ŞÅÓùûùãóò¥áÙãÁÊà

	local hpUp = sq_GetLevelData(obj, SKILL_MAGE_AVATAR, 1, skill_level).tofloat() * sq_GetAbilityConvertRate(obj, CONVERT_TABLE_TYPE_HP);//HPß¾ùÚğ«ã®Õá
	local p_m_Defense = sq_GetLevelData(obj, SKILL_MAGE_AVATAR, 2, skill_level);//Úª×â¡¢ ØªÛöÛÁåÙÕôñòÊ¥Õá
	local attackSpeed = sq_GetLevelData(obj, SKILL_MAGE_AVATAR, 3, skill_level);//ÍôÌªáÜÓøñòÊ¥Õá
	local moveSpeed = sq_GetLevelData(obj, SKILL_MAGE_AVATAR, 4, skill_level);//ì¹ÔÑáÜÓøñòÊ¥Õá
	local allActiveStatusResistance = sq_GetLevelData(obj, SKILL_MAGE_AVATAR, 6, skill_level);//ì¶ßÈßÒ÷¾ù÷àõñòÊ¥Õá

	local appendage_icon = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, SKILL_MAGE_AVATAR, false, "character/mage/avatar/ap_avatar_icon.nut", false);//ĞåÊÇßäİ¾Ê¥ß¾icon
	appendage_icon.setAppendCauseSkill(BUFF_CAUSE_SKILL, ENUM_CHARACTERJOB_MAGE, SKILL_MAGE_AVATAR, skill_level); // buffÓñøö
	CNSquirrelAppendage.sq_AppendAppendageID(appendage_icon, obj, obj, APID_MAGE_AVATAR_ICON, false);//àâöÇßæüù
	appendage_icon.sq_SetValidTime(validTime);//àâöÇêóüùãÁÊà

	local change_appendage = appendage_icon.sq_getChangeStatus("changeStatus");//üòÔğôøã·ßÒ÷¾
	if(!change_appendage)//?Ê£İ¾Ê¥ìéËÁßÒ÷¾
		change_appendage = appendage_icon.sq_AddChangeStatusAppendageID(obj, obj, 0, CHANGE_STATUS_TYPE_HP_MAX, false, 0, APID_COMMON);

	if(change_appendage)//İ¾Ê¥ìéËÁı­ î¤İ¾Ê¥îÜãóß¾î¢ó­İ¾Ê¥Ü¬îÜáÕàõ
	{
		change_appendage.clearParameter();//?ğ¶
		change_appendage.addParameter(CHANGE_STATUS_TYPE_HP_MAX, false, hpUp.tofloat());
		change_appendage.addParameter(CHANGE_STATUS_TYPE_EQUIPMENT_PHYSICAL_DEFENSE, false, p_m_Defense.tofloat());
		change_appendage.addParameter(CHANGE_STATUS_TYPE_EQUIPMENT_MAGICAL_DEFENSE, false, p_m_Defense.tofloat());
		change_appendage.addParameter(CHANGE_STATUS_TYPE_ATTACK_SPEED, false, attackSpeed.tofloat());
		change_appendage.addParameter(CHANGE_STATUS_TYPE_MOVE_SPEED, false, moveSpeed.tofloat());
		change_appendage.addParameter(CHANGE_STATUS_TYPE_ACTIVESTATUS_TOLERANCE_ALL, false, allActiveStatusResistance.tofloat());
	}

	local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, SKILL_MAGE_AVATAR, true, "character/mage/avatar/ap_avatar.nut", false);//ĞåÊÇßäİ¾Ê¥ß¾ap
	CNSquirrelAppendage.sq_AppendAppendageID(appendage, obj, obj, APID_MAGE_AVATAR, false);//àâöÇßæüù

}



//////////////////////////////////////////÷÷Ó¨ô¥åÚì£ÊÆßÒ÷¾ù»ÌÚüµá¶áÕani////////////////////////////////////////


//åıÍığíî¤åÚ etc ñéîÜani£¬íâŞÅéÄó®ùŞâ¦ÕÎòäú¼àâöÇ
function setCurrentAnimation_mage_avatar(obj, aniName)
{
	//åıÍıÜôãÀì£ÊÆßÒ÷¾ù» òÁïÈÚ÷üŞÊ£
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/avatar/ap_avatar.nut"))
		return false;

	local aniId = -1;//ôøã·aniID?
	switch(aniName.tolower())//ï®?á³ŞĞ
	{
		case "chaserclusterbodystart_09.ani": aniId = 100; break;
		case "chaserclusterbodyend_06.ani": aniId = 101; break;
		case "avatardance_a.ani": aniId = 102; break;
		case "avatardance_b.ani": aniId = 103; break;
		case "avatardance_c.ani": aniId = 104; break;
		case "avatardance_d.ani": aniId = 105; break;
		case "avatardance_e01.ani": aniId = 106; break;
		case "avatardance_e02.ani": aniId = 107; break;
		case "avatardance_f01.ani": aniId = 108; break;
		case "avatardance_f02.ani": aniId = 109; break;
		case "nnnewswing_body.ani": aniId = 110; break;
	}

	if(aniId != -1)
		obj.sq_SetCurrentAnimation(aniId);//àâöÇani
	else
		return false;

	return true;//Ú÷üŞ? à÷Ííôğüµ
}

//î¤îïÏÑcommonñéàâöÇîÜani íâŞÅéÄó®ùŞâ¦ÕÎòäú¼àâöÇÙëĞïüùÍı
function setCurrentAnimation_avatar_eff(obj, aniName, isRewind)
{
	//local eff_ani = sq_CreateAnimation("character/mage/effect/animation/avatar/js60qq506807329_skin/", aniName + ".ani");
	local eff_ani = null;

	eff_ani = obj.getVar().GetAnimationMap("mage_avatar_" + aniName, "character/mage/effect/animation/avatar/js60qq506807329_skin/" + aniName + ".ani");
	if(eff_ani && isRewind)
		sq_Rewind(eff_ani);//ÓîüŞ ñì÷ë

	return eff_ani;//Ú÷üŞËÇÜ¨ı­îÜani
}




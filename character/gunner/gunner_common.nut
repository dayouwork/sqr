
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????¬à?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?¬Ö{???????A???|?i?H???{?C

 

function procSkill_Priest_qumo3(obj)
{
	if (sq_getGrowType(obj) == 1) 	//ÏÌØª
	{
		local skillLevel = sq_GetSkillLevel(obj, 9);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(24014);//øÚüòOBJ
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(24014, i);
				if(!object) continue;
			local fanwei = obj.sq_GetIntData(9, 8);
			local sizeRate = fanwei;//Ý·åøsizerate??fanwei
				sizeRate = sizeRate.tofloat()/100.0;//ß©Ûö£¬ç¯úÂãùð·ÓÞá³
				local pAni = object.getCurrentAnimation();//ÔðÓðani
			//Û¯ÓÞá¶êó[basic motion]ñéîÜani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//ñòÊ¥ani alsÝ¾Ê¥ aniÓÞá³ÝïÖÇ
			//Û¯ÓÞÍôÌª÷÷ïÒ
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}


 
function setEnableCancelSkill_Gunner(gcdkpnbmr_TF, m63uYAgFIxMXOJ)
{
 if(!gcdkpnbmr_TF)
 return false;
 
 if(!gcdkpnbmr_TF.isMyControlObject())
 return false;
 if(!m63uYAgFIxMXOJ)
 return true;
 gcdkpnbmr_TF.setSkillCommandEnable(232, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(233, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(234, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(235, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(236, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(237, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(238, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(239, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(240, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(241, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(242, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(243, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(244, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(245, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(246, m63uYAgFIxMXOJ); 
 gcdkpnbmr_TF.setSkillCommandEnable(247, m63uYAgFIxMXOJ); 
 return true;
} 



 
function procSkill_Gunner(obj)
{
	Gunner_2nd_Gunner_HS1(obj);//Ñ¦Ìþð¾â¢
	procSkill_HOLDANDGO(obj);//Ñ¦Ìþò¦Öµ
}



function procSkill_HOLDANDGO(obj) 
{
	if(!obj) return;

	local skill_level = obj.sq_GetSkillLevel(HOLDANDGO);
	if(skill_level > 0)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, HOLDANDGO, false, "character/gunner/holdandgo/ap_holdandgo.nut", true);
	}
}


function setState_Gunner(obj, state, datas, isResetTimer)
{
	//OutSubState(obj, state, datas);
	//PrintOutSubstate(obj, state, datas);
	setState_Gunner_ranger(obj, state, datas, isResetTimer);
	setState_dragonslayerlaser(obj, state, datas, isResetTimer);//Øþ×£êÀÍ¯Ø£í­
}

function setState_Gunner_ranger(obj, state, datas, isResetTimer)
{
	if(sq_GetSkillLevel(obj, 126)<1) return;
		local SubState1 = obj.sq_GetVectorData(datas, 1);
		local skillIndex = obj.getCurrentSkillIndex();
		local WeaponSubType = obj.getWeaponSubType();
		switch(state)
		{
			case 8:
					if(WeaponSubType == 0 && SubState1 == 5)
					{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(157, STATE_PRIORITY_FORCE, true);
					}
					else if(WeaponSubType == 0 && SubState1 == 20)
					{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(158, STATE_PRIORITY_FORCE, true);
					}
			break;
		}
	return;
}

function addSetStatePacket_Gunner(obj, state, datas)
{
	if(!obj) return;
	addSetStatePacket_Gunner_SATELASER(obj, state, datas);
	gunner_Launcher_addSetStatePacket(obj, state, datas);
	gunner_spitfire_addSetStatePacket(obj, state, datas);
	gunner_ranger_addSetStatePacket(obj, state, datas);
	return;
}

function gunner_ranger_addSetStatePacket(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 126)<1) return;
		local SubState1 = obj.sq_GetVectorData(datas, 1);
		local skillIndex = obj.getCurrentSkillIndex();
		local WeaponSubType = obj.getWeaponSubType();
		switch(state)
		{
			case 24:
					if(WeaponSubType == 0)
					{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(159, STATE_PRIORITY_FORCE, true);
					}
			break;
		}
	return;
}


function gunner_spitfire_addSetStatePacket(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 243)<1) return;
		local SubState0 = obj.sq_GetVectorData(datas, 0);
		local skillIndex = obj.getCurrentSkillIndex();
		switch(state)
		{
			case 31:
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(152, STATE_PRIORITY_FORCE, true);
			break;
			case 8:
					if(skillIndex == 53)
					{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(153, STATE_PRIORITY_FORCE, true);
					}
			break;
			case 59:
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(156, STATE_PRIORITY_FORCE, true);
			break;
		}
	return;
}


function gunner_Launcher_addSetStatePacket(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 249)<1) return;
		local SubState = obj.sq_GetVectorData(datas, 0);
		switch(state)
		{
			case 234:
					if(SubState == 2)
					{
					obj.sq_StartWrite();
					obj.sq_WriteDword(106);
					obj.sq_SendCreatePassiveObjectPacket(24334, 0, 170, 0, 80);
					}
			break;
			case 232:
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(150, STATE_PRIORITY_FORCE, true);
			break;
			case 36:
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(151, STATE_PRIORITY_FORCE, true);
			break;
		}
	return;
}



function addSetStatePacket_Gunner_SATELASER(obj, state, datas)
{
	if(!obj) return -1;
	local skill = sq_GetSkill(obj, SKILL_GUNNER_SATELASER);
	local satelaser = sq_GetSkillLevel(obj, SKILL_GUNNER_SATELASER);
	if(satelaser > 0)
	{
	switch(state)
	{
		case 13:
				local SubState = obj.sq_GetVectorData(datas, 2);
				if(SubState == 54)
				{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(10);
					obj.sq_AddSetStatePacket(126, STATE_PRIORITY_FORCE, true);
				}
		break;
	}
	}
	return 1;
}
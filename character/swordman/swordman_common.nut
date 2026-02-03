
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????��?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?��{???????A???|?i?H???{?C

 
function setEnableCancelSkill_Swordman(L06dWGKb5aI3r7H7QSrA5ibM, qRL2OhIGB0ACo7fcn9)
{
 if(!L06dWGKb5aI3r7H7QSrA5ibM)
 return false;
 if(!L06dWGKb5aI3r7H7QSrA5ibM.isMyControlObject())
 return false;
 if(!qRL2OhIGB0ACo7fcn9)
 return true;
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(229, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(230, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(231, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(232, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(233, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(234, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(235, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(236, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(237, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(238, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(239, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(240, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(241, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(242, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(243, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(244, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(245, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(246, qRL2OhIGB0ACo7fcn9); 
 L06dWGKb5aI3r7H7QSrA5ibM.setSkillCommandEnable(247, qRL2OhIGB0ACo7fcn9); 
 return true;
} 


function Swordman_berserker_addSetStatePacket(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 249)<1) return;
		local SubState = obj.sq_GetVectorData(datas, 0);
		switch(state)
		{
			case 35:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(153, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 26:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(154, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 43:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(155, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
		}
	return;
}
 
function Swordman_Soulbringer_addSetStatePacket(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 171)<1) return;
		local SubState = obj.sq_GetVectorData(datas, 0);
		switch(state)
		{
			case 20:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(150, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 42:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(151, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 33:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(152, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
		}
	return;
}
 
 function Swordman_Asura_addSetStatePacket(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 251)<1) return;
		local SubState = obj.sq_GetVectorData(datas, 0);
	switch(state)
	{
		case 34:
				obj.sq_IntVectClear()
				obj.sq_IntVectPush(0)
				obj.sq_AddSetStatePacket(250, STATE_PRIORITY_IGNORE_FORCE, true)
		break;
		case 24:
				if(SubState == 99)
				{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(251, STATE_PRIORITY_IGNORE_FORCE, true)
				}
		break;
		case 13:
				local SubState = obj.sq_GetVectorData(datas, 2);
				if(SubState == 74)
				{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(252, STATE_PRIORITY_IGNORE_FORCE, true)
				}
		break;
		case 31:
				obj.sq_IntVectClear()
				obj.sq_IntVectPush(0)
				obj.sq_AddSetStatePacket(157, STATE_PRIORITY_IGNORE_FORCE, true)
		break;
	}
	return;
}
 
 
function setState_Swordman(obj, state, datas, isResetTimer)
{
 if(!obj) return;
	//OutSubState(obj, state, datas);
	//PrintOutSubstate(obj, state, datas); 
	setState_dragonslayerlaser(obj, state, datas, isResetTimer);//��ף��ͯأ��
	setState_Swordman_swordman_handlingsword(obj, state, datas, isResetTimer);//������
	local substate0 = obj.sq_GetVectorData(datas, 0);
	local skillLevel = sq_GetSkillLevel(obj, 253);
	if(state == 44 && substate0 == 2)
	{
		obj.sq_IntVectClear();
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_IGNORE_FORCE, true);
	}
 return 0;
} 


function addSetStatePacket_Swordman(obj, state, datas)
{
 if(!obj) return -1;
Swordman_Asura_addSetStatePacket(obj, state, datas);
Swordman_Soulbringer_addSetStatePacket(obj, state, datas);
Swordman_berserker_addSetStatePacket(obj, state, datas);
 switch(state)
 {
 case STATE_ATTACK:
 local yiYlzAFaT9vk = obj.sq_GetVectorData(datas, 0); 
 local CcjpIL0LMdfQAGQlD7eL3A = obj.sq_GetVectorData(datas, 1); 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_kalla.nut") 
 && CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_ghoststep.nut")) 
 {
 if(obj.sq_IsMyControlObject()) 
 {
 obj.sq_IntVectClear();
 obj.sq_IntVectPush(0); 
 obj.sq_IntVectPush(0); 
 obj.sq_AddSetStatePacket(44, STATE_PRIORITY_USER, true); 
 }
 return -1;
 }
 switch(yiYlzAFaT9vk)
 {
 case 2: 
 if(obj.isCurrentCutomAniIndex(58) && CcjpIL0LMdfQAGQlD7eL3A == -1) 
 {
 local ZCmSXcFKR8sUuV6s = sq_GetSkill(obj, 76); 
 if(ZCmSXcFKR8sUuV6s && !ZCmSXcFKR8sUuV6s.isSealFunction()) 
 {
 if(obj.sq_IsMyControlObject())
 {
 obj.sq_IntVectClear();
 obj.sq_IntVectPush(0);
 obj.sq_AddSetStatePacket(STATE_ATTACK, STATE_PRIORITY_USER, true);
 }
 return -1;
 }
 }
 break;
 }
 break;
 }
 return 1;
} 


function RemoveAllAnimation(obj)
{
	local var = obj.getVar("aniobj");
	local max_aniObj = var.get_obj_vector_size();
	for(local i = 0; i < max_aniObj; i ++)
	{
		local aniObj = var.get_obj_vector(i);
		if(aniObj)
		aniObj.setValid(false);
	}
	obj.getVar("aniobj").clear_obj_vector();
}


function procAppend_Flowmind_Comminterrupt(obj) {
	if (!obj) {
		return;
	}
	if (sq_getGrowType(obj) > 1) {
		return;
	}
	local mystate = obj.sq_GetState();
	local substatejump = obj.getVar("jumpsteps").get_vector(0);
	local substateflow1 = obj.getVar("flowmind1s").get_vector(0);
	local currentJumpT = 0;
	if (mystate == 3 || mystate == 4 || mystate == 5 || mystate == 9 || mystate == 16 || mystate == 7 || mystate == 25) return;
	if (mystate == 6 && substatejump == 1) return;
	if (mystate == 6) {
		local pAni = obj.sq_GetCurrentAni();
		currentJumpT = sq_GetCurrentTime(pAni);
	} else {
		currentJumpT = 0;
	}
	if (sq_GetZPos(obj) == 0 && (mystate == 0 || mystate == 14 || mystate == 63)) {
		EnableSoften(obj, 107, 62); //׵����
		SetSkillState(obj, 107, 62, [0, 61]);
	}
	if (mystate == 29) {
		local pAni = obj.sq_GetCurrentAni();
		local currentT = sq_GetCurrentTime(pAni);
		if (currentT > 300) 
		{
			EnableSoften(obj, 107, 62); //׵����
			SetSkillState(obj, 107, 62, [0, 61]);
		}
	}
	if (mystate == 0 || mystate == 8 || mystate == 14 || mystate == 62 || mystate == 64 || mystate == 29 || mystate == 147) //��׵������
	{
		EnableSoften(obj, 108, 63); //׵���?
		SetSkillState(obj, 108, 63, [0, 61, 62, 104, 0]);
	}
	local skill = sq_GetSkill(obj, 109);
	local level = sq_GetSkillLevel(obj, 109);
	if (level > 0 && (mystate == 0 || mystate == 8 || mystate == 14 || mystate == 63 || mystate == 62 || mystate == 29)) {
		EnableSoften(obj, 109, 64); //׵���?
		SetSkillState(obj, 109, 64, [0, 6, 61]);
	}
}


function procAppend_Swordman_gq(obj)
{
	if(sq_getGrowType(obj) == 2)
	{
		if(IsKallaValid(obj) == true)
		{
			sq_GetSkill(obj, 82).setCommandEnable(false); 
			obj.setSkillCommandEnable(82,false);
		}
		local CoreObj = obj.getMyPassiveObject(20054,0);
		if(CoreObj)
		{
			if(!CoreObj.isMyControlObject()) return;
			obj.flushCommandEnable();
			local ani = sq_GetCurrentAnimation(CoreObj);
			local Objframeindex = ani.GetCurrentFrameIndex();
			if(Objframeindex == 9)
			{
				obj.getVar("bleach").setBool(0, true);
			}else
			{
				obj.getVar("bleach").setBool(0, false);
			}
		}
		local CoreObj = obj.getMyPassiveObject(20053,0);
		if(CoreObj)
		{
			if(!CoreObj.isMyControlObject()) return;
			if(obj.getVar("bleach").getBool(0) == true && sq_GetDistanceObject(CoreObj, obj, false) <= sq_GetIntData(obj, 87, 2) / 2)
			{
				obj.getVar("kalla").clear_ct_vector();
				obj.getVar("GhostStep").clear_ct_vector();
			}
		}
	}
}

function procSkill_Swordman(obj)
{
	if(!obj) return;
	
	for(local i = 0; i < obj.getMyPassiveObjectCount(20066); i++)
	{
		local passiveobj = obj.getMyPassiveObject(20066, i);
		if(!passiveobj) continue;
		local pAtk = sq_GetCurrentAttackInfo(passiveobj);
		sq_SetCurrentAttackPower(pAtk, 0);
		sq_SetCurrentAttackBonusRate(pAtk, obj.sq_GetBonusRateWithPassive(103, -1, 4,1.0));
	}
	
	proc_stateofinvisiblesword(obj);
	procSkill_nuqi4(obj);
	procSkill_nuqi5(obj);
	procSkill_nuqi6(obj);
	procSkill_nuqi7(obj);
	procSkill_nuqi8(obj);
	procSkill_nuqi9(obj);
	procSkill_jianwuchongjibo(obj);
	procSkill_wuxingjianyi(obj);
}


function procSkill_nuqi4(obj)
{
	if (sq_getGrowType(obj) == 3) 	
	{
		local skillLevel = sq_GetSkillLevel(obj, SKILL_DEFANEBLOOD);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(20009);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(20009, i);
				if(!object) continue;
				local sizeRate = 100+100;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//����ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥani alsݾʥ ani�������?
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}

function procSkill_nuqi5(obj)
{
	if (sq_getGrowType(obj) == 3) 	
	{
		local skillLevel = sq_GetSkillLevel(obj, SKILL_DEFANEBLOOD);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(20120);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(20120, i);
				if(!object) continue;
				local sizeRate = 100+100;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//����ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥani alsݾʥ ani�������?
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}


function procSkill_nuqi6(obj)
{
	if (sq_getGrowType(obj) == 3) 	
	{
		local skillLevel = sq_GetSkillLevel(obj, SKILL_DEFANEBLOOD);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(20031);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(20031, i);
				if(!object) continue;
				local sizeRate = 100+100;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//����ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥani alsݾʥ ani�������?
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}

function procSkill_nuqi7(obj)
{
	if (sq_getGrowType(obj) == 3) 	
	{
		local skillLevel = sq_GetSkillLevel(obj, SKILL_DEFANEBLOOD);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(20121);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(20121, i);
				if(!object) continue;
				local sizeRate = 100+100;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//����ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥani alsݾʥ ani�������?
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}

function procSkill_nuqi8(obj)
{
	if (sq_getGrowType(obj) == 3) 	
	{
		local skillLevel = sq_GetSkillLevel(obj, SKILL_DEFANEBLOOD);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(20010);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(20010, i);
				if(!object) continue;
				local sizeRate = 100+100;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//����ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥani alsݾʥ ani�������?
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}

function procSkill_nuqi9(obj)
{
	if (sq_getGrowType(obj) == 3) 	
	{
		local skillLevel = sq_GetSkillLevel(obj, SKILL_DEFANEBLOOD);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(20122);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(20122, i);
				if(!object) continue;
				local sizeRate = 100+100;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//����ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥani alsݾʥ ani�������?
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}

function procSkill_leishen(obj)
{
	if (sq_getGrowType(obj) == 4) 	
	{
		local skillLevel = sq_GetSkillLevel(obj, 251);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(24321);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(24321, i);
				if(!object) continue;
				local sizeRate = 100+50;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//����ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥani alsݾʥ ani�������?
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}

function procSkill_jianwuchongjibo(obj)
{
	if (sq_getGrowType(obj) == 1) 	
	{
		local skillLevel = sq_GetSkillLevel(obj, 73);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(20147);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(20147, i);
				if(!object) continue;
				local sizeRate = 100+100;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//����ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥani alsݾʥ ani�������?
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}


function procSkill_wuxingjianyi(obj)
{
	if (sq_getGrowType(obj) == 1) 	
	{
		local skillLevel = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(24396);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(24396, i);
				if(!object) continue;
				local sizeRate = 100+50;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//����ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//��ʥani alsݾʥ ani�������?
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}


function proc_stateofinvisiblesword(obj)
{
	local skill_level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
	if(skill_level > 0)
	{
		if (!CNSquirrelAppendage.sq_IsAppendAppendage(obj, 
		"character/swordman/stateofinvisiblesword/ap_qq1741449942_stateofinvisiblesword.nut") )
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, SKILL_stateofinvisiblesword, false, 
			"character/swordman/stateofinvisiblesword/ap_qq1741449942_stateofinvisiblesword.nut", true);
			appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), SKILL_stateofinvisiblesword, skill_level);
			CNSquirrelAppendage.sq_AppendAppendageID(appendage, obj, obj, SKILL_stateofinvisiblesword, true);
		}
	}
}

function IsKallaValid(obj)
{
	if (!obj) return;
	local Current = 0;
	local time = obj.getVar("kalla").get_ct_vector(0);
	local Validtime = sq_GetLevelData(obj, 82, 0, obj.sq_GetSkillLevel(82));
	if (time != null)
	{
		Current = time.Get();
		if (Current > 0 && Current <= Validtime)
		{
			return true;
		}else if(Current > Validtime)
		{
			obj.flushCommandEnable();
			obj.getVar("kalla").clear_ct_vector();
		}
	}
	return false;
}

function IsGhostStepValid(obj)
{
	if (!obj) return;
	local Current = 0;
	local time = obj.getVar("GhostStep").get_ct_vector(0);
	local Validtime = sq_GetLevelData(obj, 18, 0, obj.sq_GetSkillLevel(18));
	if (time != null)
	{
		Current = time.Get();
		if (Current > 0 && Current <= Validtime)
		{
			return true;
		}else if(Current > Validtime)
		{
			obj.flushCommandEnable();
			obj.getVar("GhostStep").clear_ct_vector();
		}
	}
	return false;
}


function ProcMysticquip(obj)
{
	if(sq_GetSkillLevel(obj, 253) > 0)
	{
		local tempp11 = obj.getWeaponSubType();
		if(obj.getVar("swordStor").size_vector()<1)
		{
			obj.getVar("swordStor").push_vector(tempp11);
			return;
		}
		local SwordW = obj.getVar("swordStor").get_vector(0);
		if(tempp11 != SwordW)
		{
			obj.getVar("swordStor").clear_vector();
			obj.getVar("swordStor").push_vector(tempp11);
			obj.sq_StartWrite();
			obj.sq_WriteDword(400);
			obj.sq_SendCreatePassiveObjectPacket(24398, 0, 0, 0, 0);
			local AP_path = "character/swordman/mysticequip/ap_mysticequip.nut";
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 253, false, AP_path , true);
			if(appendage)
			{
				local BUFF = sq_GetSkillLevel(obj, 253);
				local BUFFDAT1 = sq_GetLevelData(obj, 253, 1, BUFF);
				local BUFFDAT2 = sq_GetLevelData(obj, 253, 2, BUFF);
				local BUFFDAT3 = sq_GetLevelData(obj, 253, 3, BUFF);
				appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), 253, BUFF);
				appendage.sq_SetValidTime(BUFFDAT1);
				local change_appendage = appendage.sq_getChangeStatus("mysticequip");
				if(!change_appendage)
				{
					change_appendage = appendage.sq_AddChangeStatus("mysticequip",obj, obj, 0, CHANGE_STATUS_TYPE_ATTACK_SPEED  , false, BUFFDAT2 );
					
				}
				else if(change_appendage)
				{
					change_appendage.clearParameter();
					change_appendage.addParameter(CHANGE_STATUS_TYPE_ATTACK_SPEED, false, BUFFDAT2.tofloat());
					change_appendage.addParameter(CHANGE_STATUS_TYPE_MOVE_SPEED, false, BUFFDAT3.tofloat());
				}
			}
		}
	}
}


function FighrtillusionBomb(obj)
{
	if(!obj.isMyControlObject()) return;
	obj.setSkillCommandEnable(69,true);
	local b_useskill = obj.sq_IsEnterSkill(69);
	if(b_useskill != -1)
	{
		local objectManager = obj.getObjectManager();
		for(local i=0;i<objectManager.getCollisionObjectNumber();++i)
		{
			local object = objectManager.getCollisionObject(i);
			if(object && !obj.isEnemy(object) && object.isObjectType(OBJECTTYPE_ACTIVE))
			{
				local index = object.getCollisionObjectIndex();
				if(index == 60040 || index == 60066)	//60066
				{
					local attackPower = obj.sq_GetPowerWithPassive(69, -1, 0, -1, 1.0);
					local SizeInt = sq_GetIntData(obj,69, 0);
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(69);
					sq_BinaryWriteDword(attackPower);
					sq_BinaryWriteDword(SizeInt);
					sq_SendCreatePassiveObjectPacketPos(obj, 24373, -1, object.getXPos(), object.getYPos(), 50);
					
					local activeObj = sq_GetCNRDObjectToActiveObject(object);
					activeObj.setValid(false);
					sq_IntVectorClear(sq_GetGlobalIntVector());
					sq_IntVectorPush(sq_GetGlobalIntVector(),0);
					sq_AddSetStatePacketActiveObject(activeObj, STATE_DIE, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
				}
			}
		}
	}
}


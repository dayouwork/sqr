xuanwengongjijiange <- 150;//úÛÚ£ÍôÌªÊàÌ°
xuanwenshengchengzuidashuliang <- 12;//úÛÚ£ßæà÷õÌÓÞâ¦Õá
xuanwenchixushijian <- 60000;//úÛÚ£ò¥áÙãÁÊà


function onStartMap_Mage(obj)
{
	local a = 0;
	local cloud = null;
	local count = obj.getMyPassiveObjectCount(24336);
	for (local i = 0; i < count; i++)
	{
		local acidcloud = obj.getMyPassiveObject(24336, i);
		if(!acidcloud) continue;
		if (acidcloud && sq_IsMyControlObject(acidcloud))
		{
			if(acidcloud.getVar("id").get_vector(0) == 0 && acidcloud.getVar("state").get_vector(0) != 17)
			{
				a++;
				cloud = acidcloud;
			}
		}
	}
	if(a > 0 && cloud != null)
	{
		cloud.sq_PlaySound("REDCANDY_HAIL_LOOP",243361);
	}
}

function setState_Mage_bellatrix(obj, state, datas, isResetTimer)
{
	switch (obj.getCurrentSkillIndex())
	{
		case 83:
			if(!CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_chaser.nut"))
				CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/mage/appendage/ap_chaser.nut");
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, obj.getCurrentSkillIndex(), false, "character/mage/appendage/ap_chaser.nut", true);
		break;
	}
}

function Mage_Battle_addSetStatePacket(obj, state, datas)
{
	if(!obj) return;
	local SubState = obj.sq_GetVectorData(datas, 1);
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut") == true)
	{
		switch(state)
		{
			case 244:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(150, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 243:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(151, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 24:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(152, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 28:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(153, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 27:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(154, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 25:
					if(SubState == 68)
					{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(155, STATE_PRIORITY_IGNORE_FORCE, true)
					}
			break;
			case 248:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(156, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 47:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(157, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 247:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(158, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 242:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(159, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 50:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(161, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 51:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(162, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
		}
	}
	return;
}

function Mage_eleme_addSetStatePacket(obj, state, datas)
{
	if(!obj) return;
	local SubState = obj.sq_GetVectorData(datas, 1);
	{
		switch(state)
		{
			case 46:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(165, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
		}
	}
	return;
}

function Mage_eleme_setstate(obj, state, datas, isResetTimer)
{
	if(sq_GetSkillLevel(obj, 33)<1) return;
	local SubState = obj.sq_GetVectorData(datas, 2);
		switch(state)
		{
			case 13:
					if(SubState == 26)
					{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(163, STATE_PRIORITY_IGNORE_FORCE, true)
					}
					else if(SubState == 57)
					{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(164, STATE_PRIORITY_IGNORE_FORCE, true)
					}
			break;
		}
	return;
}



function setState_Mage(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	//OutSubState(obj, state, datas);
	//PrintOutSubstate(obj, state, datas);
	Mage_eleme_setstate(obj, state, datas, isResetTimer);
	setState_Mage_jueduizhipei(obj, state, datas, isResetTimer);//?Óßò¨ÛÕ
	setState_dragonslayerlaser(obj, state, datas, isResetTimer);//Øþ×£êÀÍ¯Ø£í­
	setState_Mage_bellatrix(obj, state, datas, isResetTimer);
}


function setState_Mage_jueduizhipei(obj, state, datas, isResetTimer)
{
	if(!obj) return;
		if(state == 24)
		{
			local useskill = obj.sq_IsEnterSkill(20);
			if(useskill != -1)
			{
				local skill_01 = sq_GetSkill(obj, 209);
				local skill_level_01 = sq_GetSkillLevel(obj, 209);
				if(skill_01 && skill_level_01 > 0)
				{
					if(sq_GetVectorData(datas, 1) == 1)
					{
						obj.sq_SetCurrentAnimation(178);
					}
					else
					{
						obj.sq_SetCurrentAnimation(177);
						obj.getVar("hit_count").clear_vector();
						obj.getVar("hit_count").push_vector(0);
					}
				}
				else
				{
					obj.sq_SetCurrentAnimation(179);
				}
			}
		}
}


 
 
function setEnableCancelSkill_Mage(obj, isEnable) {
	if (!obj) return false;

	if (!obj.isMyControlObject()) return false;
	if (!isEnable) return true;
	if (!CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut")) {
		obj.setSkillCommandEnable(242, isEnable);
		obj.setSkillCommandEnable(243, isEnable);
		obj.setSkillCommandEnable(244, isEnable);
		obj.setSkillCommandEnable(245, isEnable);
	}
	obj.setSkillCommandEnable(246, isEnable);
	obj.setSkillCommandEnable(247, isEnable);
	obj.setSkillCommandEnable(249, isEnable);
	obj.setSkillCommandEnable(250, isEnable);
	obj.setSkillCommandEnable(251, isEnable);
	obj.setSkillCommandEnable(252, isEnable);
	obj.setSkillCommandEnable(253, isEnable);
	obj.setSkillCommandEnable(131, isEnable);
	obj.setSkillCommandEnable(132, isEnable);
	obj.setSkillCommandEnable(133, isEnable);
	obj.setSkillCommandEnable(134, isEnable);
	obj.setSkillCommandEnable(135, isEnable);
	obj.setSkillCommandEnable(136, isEnable);
	obj.setSkillCommandEnable(137, isEnable);
	obj.setSkillCommandEnable(138, isEnable);
	obj.setSkillCommandEnable(139, isEnable);
	obj.setSkillCommandEnable(126, isEnable);
	return true;
}

 



function addSetStatePacket_Mage(obj, state, datas) {
	if (!obj) return -1;
	Mage_Battle_addSetStatePacket(obj, state, datas);
	Mage_eleme_addSetStatePacket(obj, state, datas);
	switch (state) {
		case 31:
			local subState = obj.sq_GetVectorData(datas, 0);
			if (subState == 0) {
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(1);
				obj.sq_AddSetStatePacket(31, STATE_PRIORITY_USER, true);
				return -1;
			}
			break;
		case 29:
			local subState = obj.sq_GetVectorData(datas, 0);
			if (subState == 0) {
				if (!CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/dragondance/ap_dragondance_proc_skill.nut")) return 1;

				obj.sq_IntVectClear();
				if (CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/avatar/ap_avatar.nut"))
					obj.sq_IntVectPush(1);
				else
					obj.sq_IntVectPush(0);
				obj.sq_AddSetStatePacket(248, STATE_PRIORITY_USER, true);
				return -1;
			}
			break;
	}
	return 1;
}


function flushCommandEnable_Mage(obj) {
	if (!obj) return 0;
	if (!obj.isInBattle()) {
		sq_SetAllCommandEnable(obj, false);
		return 2;
	}
	local customData = null;

	if (CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_bellatrix.nut")) {
		for (local customData1 = 242; customData1 <= 244; customData1++) {
			customData = sq_GetSkill(obj, customData1);
			if (customData) customData.setCommandEnable(false);
		}
		customData = sq_GetSkill(obj, 66);
		if (customData) customData.setCommandEnable(true);
		customData = sq_GetSkill(obj, 68);
		if (customData) customData.setCommandEnable(true);

		if (CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/dragondance/ap_dragondance_proc_skill.nut")) {
			customData = sq_GetSkill(obj, 69);
			if (customData) customData.setCommandEnable(true);
		}
		return 2;
	}
	return 0;
}



function onChangeSkillEffect_Mage111(obj, skillIndex, reciveData) {
	if (!obj) return;
	switch (skillIndex) {
		case 245:
			local readData = reciveData.readWord();
			switch (readData) {
				case 1:
					onAppendApEff_qq506807329_mage_avatar(obj);
					break;
			}
			break;
		case 249:
		case 250:
		case 251:
		case 253:
			local readData = reciveData.readWord();
			switch (readData) {
				case 1:
					local readData1 = reciveData.readDword();

					if (CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/mage/appendage/ap_chargingeffect.nut"))
						CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/mage/appendage/ap_chargingeffect.nut");
					local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, -1, true, "character/mage/appendage/ap_chargingeffect.nut", true);
					appendage.getVar("state").clear_vector();
					appendage.getVar("state").push_vector(1);
					appendage.getVar("limitTime").clear_vector();
					appendage.getVar("limitTime").push_vector(readData1);
					break;
			}
			break;
		case 136:
			local readData = reciveData.readWord();
			switch (readData) {
				case 1:
					local activeObj = sq_GetCNRDObjectToActiveObject(sq_GetObject(obj, reciveData.readDword(), reciveData.readDword()));
					if (activeObj.isDead()) return;
					activeObj.setMapFollowParent(obj);
					activeObj.setMapFollowType(1);
					local appendage = CNSquirrelAppendage.sq_AppendAppendage(activeObj, activeObj, 136, true, "character/mage/summonkruta/ap_summonkruta.nut", false);
					CNSquirrelAppendage.sq_Append(appendage, activeObj, activeObj, false);
					setStartInfo_appendage_mage_summonkruta(obj, appendage);
					break;
			}
			break;
		case 138:
			local readData = reciveData.readWord();
			switch (readData) {
				case 1:
					local activeObj = sq_GetCNRDObjectToActiveObject(sq_GetObject(obj, reciveData.readDword(), reciveData.readDword()));
					if (!activeObj || activeObj.isDead()) return;
					activeObj.setMapFollowParent(obj);
					activeObj.setMapFollowType(1);
					local skillLevel = sq_GetSkillLevel(obj, 138);
					local appendage = CNSquirrelAppendage.sq_AppendAppendage(activeObj, activeObj, 138, true, "character/mage/summonheilrom/ap_summonheilrom.nut", false);
					appendage.sq_SetValidTime(obj.sq_GetLevelData(138, 0, skillLevel));
					CNSquirrelAppendage.sq_Append(appendage, activeObj, activeObj, false);

					appendage.getVar("sqrChr").clear_obj_vector();
					appendage.getVar("sqrChr").push_obj_vector(obj);

					appendage.getVar("buffPx").clear_timer_vector();
					appendage.getVar("buffPx").push_timer_vector();
					local buffPx_timer = appendage.getVar("buffPx").get_timer_vector(0);
					buffPx_timer.setParameter(500, -1);
					buffPx_timer.resetInstant(0);
					break;
				case 2:
					local activeObj = sq_GetCNRDObjectToActiveObject(sq_GetObject(obj, reciveData.readDword(), reciveData.readDword()));
					if (!activeObj || activeObj.isDead()) return;
					local skillLevel = sq_GetSkillLevel(obj, 138);
					sq_SendMessage(activeObj, OBJECT_MESSAGE_GHOST, 1, 0);
					sq_PostDelayedMessage(activeObj, OBJECT_MESSAGE_GHOST, 0, 0, obj.sq_GetLevelData(138, 1, skillLevel));
					break;
			}
			break;
		case 139:
			local readData = reciveData.readWord();
			switch (readData) {
				case 1:
					local activeObj = sq_GetCNRDObjectToActiveObject(sq_GetObject(obj, reciveData.readDword(), reciveData.readDword()));
					if (!activeObj || activeObj.isDead()) return;
					activeObj.setMapFollowParent(obj);
					activeObj.setMapFollowType(1);
					local appendage = CNSquirrelAppendage.sq_AppendAppendage(activeObj, activeObj, 139, true, "character/mage/summonramos/ap_summonramos.nut", false);
					CNSquirrelAppendage.sq_Append(appendage, activeObj, activeObj, false);
					setStartInfo_appendage_mage_summonramos(obj, appendage);
					break;
			}
			break;
	}
}







function onAfterSetState_mage_elementalquake(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	local skill = sq_GetSkill(obj, 33);
	if(substate == 2 && sq_GetSkillLevel(obj, 169) > 0)
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false); 
}



function procSkill_Mage(obj)
{
	if (sq_getGrowType(obj) == 2) 	//á¯ü°
	{
		local state = obj.getState();
		if(state == 24)
		{
			local skill = sq_GetSkill(obj, 209);
			local skill_level = sq_GetSkillLevel(obj, 209);
			if(skill && skill_level > 0)
			{
				local skillA = sq_GetSkill(obj, 20);
				local skillA_level = sq_GetSkillLevel(obj, 20);
				local abc = obj.getVar("hit_count").get_vector(0);
				if(skillA && skillA.isInCoolTime() == true && abc == 0) obj.setSkillCommandEnable(20,true);
				local b_useskill = obj.sq_IsEnterSkill(20);
				if(b_useskill != -1)
				{
					obj.getVar("hit_count").set_vector(0, 1);
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(20);
					obj.sq_IntVectPush(1);
					obj.sq_AddSetStatePacket(24, STATE_PRIORITY_USER, true);
				}
			}
		}
	}
}





//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????¬à?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?¬Ö{???????A???|?i?H???{?C


function procSkill_Thief(obj)
{
	if(!obj) return;

	procSkill_HitEnd(obj);
}
 
function setEnableCancelSkill_Thief(P17_Ie67RvIkHnpfoMfPp0, XfsYmB3qtYof_mmblqAAafN)
{
 if(!P17_Ie67RvIkHnpfoMfPp0)
 return false;
 if(!P17_Ie67RvIkHnpfoMfPp0.isMyControlObject())
 return false;
 if(!XfsYmB3qtYof_mmblqAAafN)
 return true;
 P17_Ie67RvIkHnpfoMfPp0.setSkillCommandEnable(220, XfsYmB3qtYof_mmblqAAafN); 
 P17_Ie67RvIkHnpfoMfPp0.setSkillCommandEnable(221, XfsYmB3qtYof_mmblqAAafN); 
 P17_Ie67RvIkHnpfoMfPp0.setSkillCommandEnable(222, XfsYmB3qtYof_mmblqAAafN); 
 P17_Ie67RvIkHnpfoMfPp0.setSkillCommandEnable(223, XfsYmB3qtYof_mmblqAAafN); 
 P17_Ie67RvIkHnpfoMfPp0.setSkillCommandEnable(224, XfsYmB3qtYof_mmblqAAafN); 
 P17_Ie67RvIkHnpfoMfPp0.setSkillCommandEnable(225, XfsYmB3qtYof_mmblqAAafN); 
 return true;
} 



function onChangeSkillEffect_Thief111(zebrUf85bpwk, Fp6rhQKtOvlY, TMJNfY3L4tl)
{
 if(!zebrUf85bpwk) return;
 switch(Fp6rhQKtOvlY)
 {
 case 224: 
 local UPEZnSzjrt4aFf = TMJNfY3L4tl.readWord(); 
 switch(UPEZnSzjrt4aFf)
 {
 case 1: 
 local aNYI5nmGqumVvgiY = sq_GetCNRDObjectToActiveObject(sq_GetObject(zebrUf85bpwk, TMJNfY3L4tl.readDword(), TMJNfY3L4tl.readDword())); 
 if(aNYI5nmGqumVvgiY.isDead())return; 
 local OCFKys9S_yL = CNSquirrelAppendage.sq_AppendAppendage(aNYI5nmGqumVvgiY, aNYI5nmGqumVvgiY, 224, true, "character/new_thief/appendage/ap_monster_nicolas.nut", false); 
 CNSquirrelAppendage.sq_Append(OCFKys9S_yL, aNYI5nmGqumVvgiY, aNYI5nmGqumVvgiY, false);
 
 OCFKys9S_yL.getVar("sqrChr").clear_obj_vector(); 
 OCFKys9S_yL.getVar("sqrChr").push_obj_vector(zebrUf85bpwk); 
 break;
 case 2: 
 local aNYI5nmGqumVvgiY = sq_GetCNRDObjectToActiveObject(sq_GetObject(zebrUf85bpwk, TMJNfY3L4tl.readDword(), TMJNfY3L4tl.readDword())); 
 if(aNYI5nmGqumVvgiY.isDead())return; 
 if(aNYI5nmGqumVvgiY.isMyControlObject())
 {
 local KB2Bn0UZWmBEcV6oIluSgBuv = sq_GetGlobalIntVector(); 
 sq_IntVectorClear(KB2Bn0UZWmBEcV6oIluSgBuv); 
 sq_IntVectorPush(KB2Bn0UZWmBEcV6oIluSgBuv, 7); 
 sq_AddSetStatePacketActiveObject(aNYI5nmGqumVvgiY, 8, KB2Bn0UZWmBEcV6oIluSgBuv, STATE_PRIORITY_USER); 
 }
 break;
 case 3: 
 local aNYI5nmGqumVvgiY = sq_GetCNRDObjectToActiveObject(sq_GetObject(zebrUf85bpwk, TMJNfY3L4tl.readDword(), TMJNfY3L4tl.readDword())); 
 if(aNYI5nmGqumVvgiY.isDead())return; 
 sq_SetCurrentDirection(aNYI5nmGqumVvgiY, zebrUf85bpwk.getDirection()); 
 sq_MoveToNearMovablePos(aNYI5nmGqumVvgiY, 
 sq_GetDistancePos(zebrUf85bpwk.getXPos(), zebrUf85bpwk.getDirection(), 100), zebrUf85bpwk.getYPos(), 0,
 zebrUf85bpwk.getXPos(), zebrUf85bpwk.getYPos(), 0, 100, -1, 5); 
 sq_AddDrawOnlyAniFromParent(aNYI5nmGqumVvgiY, "monster/newmonsters/thief/nicolas/animation/effect/blackarachnia/start_smokenormal.ani", 0, -1, 0); 
 sq_CreateDrawOnlyObject(aNYI5nmGqumVvgiY, "monster/newmonsters/thief/nicolas/animation/effect/blackarachnia/start_blackground.ani", ENUM_DRAWLAYER_BOTTOM, true); 
 break;
 }
 break;
 }
} 

function getRestAni_Thief(obj) {
	if (!obj) return null;

	local restani = obj.sq_GetRestAni();
	local rogue = obj.sq_GetSkillLevel(SKILL_HITBLEED);

	if (rogue > 0) {
		restani = obj.sq_GetCustomAni(CUSTOM_ANI_GROWTYPE_ROGUE);
	}
	
	return restani;
}

function addSetStatePacket_Thief(obj, state, datas)
{
 if(!obj) return;
	Thief_Necromancer_addSetStatePacket(obj, state, datas);
	switch (state) {
		case 54: 
			if (obj.sq_IsMyControlObject() &&ThiefHurricaneSlotDecrease(obj)) {
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(0);
				obj.sq_AddSetStatePacket(STATE_THIEF_HURRICANE, STATE_PRIORITY_USER, true);
				return -1;
			}
		break;
		case 34: 
			if (obj.sq_IsMyControlObject()) {
				local hitbleed_level = sq_GetSkillLevel(obj, SKILL_HITBLEED);
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(hitbleed_level>0 ? 2 : 0);
				obj.sq_AddSetStatePacket(STATE_THIEF_CHAINSAW, STATE_PRIORITY_USER, true);
				return -1;
			}
		break;
		case 60: 
			local skillLevel = obj.sq_GetSkillLevel(37);
			local time = obj.sq_GetIntData(37, 0);
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 37, false,"character/thief/phantomstrom/ap_phantomstromedtimer.nut", true);
			appendage.sq_SetValidTime(time);
			appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), 37,skillLevel);
		break;
	}
	return 1;
}




 function Thief_Necromancer_addSetStatePacket(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 95)<1) return;
	local SubState = obj.sq_GetVectorData(datas, 0);
	switch(state)
	{
		case 40:
				obj.sq_IntVectClear()
				obj.sq_IntVectPush(0)
				obj.sq_AddSetStatePacket(150, STATE_PRIORITY_IGNORE_FORCE, true)
		break;
		case 59:
				obj.sq_IntVectClear()
				obj.sq_IntVectPush(0)
				obj.sq_AddSetStatePacket(151, STATE_PRIORITY_IGNORE_FORCE, true)
		break;
		case 61:
				if(SubState == 0)
				{
				obj.sq_StartWrite();
				obj.sq_WriteDword(3);
				obj.sq_SendCreatePassiveObjectPacket(24344, 0, 0, 0, 0);
				}
				else if(SubState == 1)
				{
				obj.sq_StartWrite();
				obj.sq_WriteDword(6);
				obj.sq_SendCreatePassiveObjectPacket(24344, 0, 0, 0, 0);
				}
		break;
		case 62:
				if(SubState == 2)
				{
				obj.sq_StartWrite();
				obj.sq_WriteDword(9);
				obj.sq_SendCreatePassiveObjectPacket(24344, 0, 0, 0, 0);
				}
		break;
	}
	return;
}


function setState_Thief(obj, state, datas, isResetTimer)
{
	//OutSubState(obj, state, datas);
	//PrintOutSubstate(obj, state, datas); 
	setState_dragonslayerlaser(obj, state, datas, isResetTimer);//Øþ×£êÀÍ¯Ø£í­
}





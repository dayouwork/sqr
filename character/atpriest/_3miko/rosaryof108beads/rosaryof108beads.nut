
function checkExecutableSkill_RosaryOf108Beads(CQJpUKQiA)
{
	if (!CQJpUKQiA) return false;
	local CQkQ17hb6H2 = CQJpUKQiA.sq_IsUseSkill(SKILL_ROSARYOF108BEADS);
	
	if (CQkQ17hb6H2)
	{
		CQJpUKQiA.sq_IsEnterSkillLastKeyUnits(SKILL_ROSARYOF108BEADS);
		CQJpUKQiA.sq_AddSetStatePacket(STATE_ROSARYOF108BEADS, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_RosaryOf108Beads(CQaziYNN)
{
	if (!CQaziYNN) return false;
	return true;
}

function onSetState_RosaryOf108Beads(CQ5xRutSBu, CQwduHztwDOZ, CQZMf549H, CQ8HSzGCftH)
{
	if(!CQ5xRutSBu) return;
	CQ5xRutSBu.sq_StopMove();
	CQ5xRutSBu.sq_SetCurrentAnimation(ANI_6_ROSARYOF108BEADS_BODY);
	
	if(CQ5xRutSBu.isMyControlObject())
		CQ5xRutSBu.getVar("idDown108Beads").setBool(0, true);
	local CQWaYtyOsC = CQ5xRutSBu.getVar("RosaryPassive").get_obj_vector(0);
	CQWaYtyOsC = sq_GetCNRDObjectToCollisionObject(CQWaYtyOsC);
	if(CQWaYtyOsC)
		CQWaYtyOsC.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
}

function onEndCurrentAni_RosaryOf108Beads(CQVeVFcz29Bx)
{
	if(!CQVeVFcz29Bx) return;
	if(!CQVeVFcz29Bx.isMyControlObject()) return;
	CQVeVFcz29Bx.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_RosaryOf108Beads(CQYYr2X6v, CQSR7TaIZZ5, CQf2reUQ)
{
	if(!CQYYr2X6v) return;
	if(CQSR7TaIZZ5 != SKILL_ROSARYOF108BEADS) return;
	local CQuK7AfkSw = CQf2reUQ.readDword();
	
}

function onEndState_RosaryOf108Beads(CQiMQmKeTSe, CQHXR2FHxQ)
{
	if(!CQiMQmKeTSe) return;
	local CQ7JyU9hA = CQiMQmKeTSe.getVar("RosaryPassive").get_obj_vector(0);
	CQ7JyU9hA = sq_GetCNRDObjectToCollisionObject(CQ7JyU9hA);
	if(CQ7JyU9hA && CQ7JyU9hA.getState() == 12)
		CQ7JyU9hA.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}

function onKeyFrameFlag_RosaryOf108Beads(CQvAi9Whm, CQC8dHN15)
{
	if (!CQvAi9Whm) return false;
	local CQcBA5tiUbl = sq_GetSkillLevel(CQvAi9Whm, SKILL_ROSARYOF108BEADS);
	switch(CQC8dHN15)
	{
	case 403:
		local CQAFxzxb = CQvAi9Whm.getVar("RosaryPassive").get_obj_vector(0);
		CQAFxzxb = sq_GetCNRDObjectToCollisionObject(CQAFxzxb);
		if(CQAFxzxb)
			CQAFxzxb.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
		CQvAi9Whm.sq_PlaySound("ROSARY_108BEADS_BACK");
		
		CQvAi9Whm.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		if(CQvAi9Whm.isMyControlObject())
		{
			local CQdpXt5flN = CQvAi9Whm.sq_GetIntData(SKILL_ROSARYOF108BEADS, 25);		
			local CQyEeDHDpYBO = CQvAi9Whm.sq_GetIntData(SKILL_ROSARYOF108BEADS, 34);	
			local CQNw62utd = CQvAi9Whm.sq_GetIntData(SKILL_ROSARYOF108BEADS, 35);	
			local CQbxsTcce86 = CQvAi9Whm.sq_GetBonusRateWithPassive(SKILL_ROSARYOF108BEADS, STATE_ROSARYOF108BEADS, 0,1.0);
			local CQFf5eXV = CQvAi9Whm.sq_GetIntData(SKILL_ROSARYOF108BEADS, 0)*5;		
			
			local CQg1aAaOYI = CQvAi9Whm.sq_GetBonusRateWithPassive(SKILL_ROSARYOF108BEADS, STATE_ROSARYOF108BEADS, 1,1.0);
			local CQmJkMUxI6D1 = CQvAi9Whm.sq_GetLevelData(SKILL_ROSARYOF108BEADS, 2, CQcBA5tiUbl);	
			
			local CQJsJhf73lc = CQvAi9Whm.getVar("idDown108Beads").getBool(0);
			CQvAi9Whm.sq_StartWrite();
			CQvAi9Whm.sq_WriteDword(SKILL_ROSARYOF108BEADS);
			CQvAi9Whm.sq_WriteDword(CQJsJhf73lc ? (CQdpXt5flN == 0 ? 1:2):0);
			CQvAi9Whm.sq_WriteDword(CQJsJhf73lc ? CQg1aAaOYI:CQbxsTcce86);
			CQvAi9Whm.sq_WriteDword(CQJsJhf73lc ? (CQdpXt5flN == 0 ? CQmJkMUxI6D1:(CQFf5eXV + 5)):CQFf5eXV);	
			CQvAi9Whm.sq_WriteDword(CQvAi9Whm.sq_GetIntData(SKILL_ROSARYOF108BEADS, 2));
			CQvAi9Whm.sq_WriteDword(CQdpXt5flN);
			CQvAi9Whm.sq_WriteDword(CQyEeDHDpYBO);
			CQvAi9Whm.sq_WriteDword(CQNw62utd);
			CQvAi9Whm.sq_WriteDword(CQvAi9Whm.sq_GetIntData(SKILL_ROSARYOF108BEADS, 30));
			CQvAi9Whm.sq_WriteDword(CQmJkMUxI6D1);
			CQvAi9Whm.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		return true;
	}
	return true;
}

function onProcCon_RosaryOf108Beads(CQkrmQCL)
{
	if(!CQkrmQCL) return;
	if(!CQkrmQCL.isDownSkillLastKey())
		CQkrmQCL.getVar("idDown108Beads").setBool(0, false);
}


ROSATY_CHANGQING_108_P <- [
	[-75, 50],[-65, 25],[-70, -15],[15, 45],[50, 40],
	[-50, 59],[-45, 20],[-5, 17],[45, -50],[55, 5],
	[-10, 60],[-35, -17],[-5, -9],[20, -15],[55, -29],
	[-40, -40],[10, -45],[20, 17],[66, -55],[70, -60],
]


function po_setCustomData_RosaryOf108Beads(CQaY1OIwX3, CQ5RiVTTkm2m)
{
	local CQw21R24D = CQ5RiVTTkm2m.readDword();
    CQaY1OIwX3.getVar().push_vector(CQ5RiVTTkm2m.readDword());	
    CQaY1OIwX3.getVar().push_vector(CQ5RiVTTkm2m.readDword());	
    CQaY1OIwX3.getVar().push_vector(CQ5RiVTTkm2m.readDword());	
    CQaY1OIwX3.getVar().push_vector(CQ5RiVTTkm2m.readDword());	
    CQaY1OIwX3.getVar().push_vector(CQ5RiVTTkm2m.readDword());	
    CQaY1OIwX3.getVar().push_vector(CQ5RiVTTkm2m.readDword());	
    CQaY1OIwX3.getVar().push_vector(CQ5RiVTTkm2m.readDword());	
    CQaY1OIwX3.getVar().push_vector(CQ5RiVTTkm2m.readDword());	
	
	if(CQw21R24D == 0)
	{
        local CQZKiUDE819 = sq_GetCustomAttackInfo(CQaY1OIwX3, 74);
        sq_SetCurrentAttackBonusRate(CQZKiUDE819, CQaY1OIwX3.getVar().get_vector(0));
        sq_SetCurrentAttackInfo(CQaY1OIwX3, CQZKiUDE819);
		if(CQaY1OIwX3.isMyControlObject())
			CQaY1OIwX3.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQw21R24D == 1)	
	{
        local CQZKiUDE819 = sq_GetCustomAttackInfo(CQaY1OIwX3, 76);
        sq_SetCurrentAttackBonusRate(CQZKiUDE819, CQaY1OIwX3.getVar().get_vector(0));
        sq_SetCurrentAttackInfo(CQaY1OIwX3, CQZKiUDE819);
		if(CQaY1OIwX3.isMyControlObject())
			CQaY1OIwX3.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQw21R24D == 2)	
	{
        local CQZKiUDE819 = sq_GetCustomAttackInfo(CQaY1OIwX3, 76);
        sq_SetCurrentAttackBonusRate(CQZKiUDE819, CQaY1OIwX3.getVar().get_vector(0));
        sq_SetCurrentAttackInfo(CQaY1OIwX3, CQZKiUDE819);
		if(CQaY1OIwX3.isMyControlObject())
			CQaY1OIwX3.addSetStatePacket(30, null, STATE_PRIORITY_AUTO, false, "");
		
		CQaY1OIwX3.getVar("talisePos").push_vector(CQaY1OIwX3.getXPos());
		CQaY1OIwX3.getVar("talisePos").push_vector(CQaY1OIwX3.getYPos());
	}
    
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYOF108BEADS, po_setCustomData_RosaryOf108Beads);


function po_onTimeEvent_RosaryOf108Beads(CQ8vY93GcNHX, CQWgVboiK, CQV3WpvbRPV)
{
    switch(CQWgVboiK)
    {
	case 1000:
		destroyObjectByVar(CQ8vY93GcNHX, "rosary");
		if(CQ8vY93GcNHX.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQ8vY93GcNHX);
		break;
	case 1001:
		CQ8vY93GcNHX.resetHitObjectList();
		break;
	default:
		CQ8vY93GcNHX.getVar("move").setBool(CQWgVboiK, true);					
		CQ8vY93GcNHX.getVar("time").setInt(CQWgVboiK, sq_GetObjectTime(CQ8vY93GcNHX));	
		break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYOF108BEADS, po_onTimeEvent_RosaryOf108Beads);


function po_destroy_RosaryOf108Beads(CQYZ7K9N)
{
	destroyObjectByVar(CQYZ7K9N, "rosary");
}
destroy_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYOF108BEADS,po_destroy_RosaryOf108Beads);


function po_onEndCurrentAni_RosaryOf108Beads(CQSXr7ZS4x)
{
    if(CQSXr7ZS4x.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQSXr7ZS4x);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYOF108BEADS, po_onEndCurrentAni_RosaryOf108Beads);


function po_onKeyFrameFlag_RosaryOf108Beads(CQdA7cEvnIp, CQyuIun9)
{
	local CQNUlHNCTQ = CQdA7cEvnIp.getState();
	switch(CQNUlHNCTQ)
	{
	case 20:
		local CQbkK4PWoazS = CQdA7cEvnIp.getVar().get_vector(1)*2;
		CQdA7cEvnIp.setTimeEvent(1001, CQdA7cEvnIp.getVar().get_vector(2)/CQbkK4PWoazS, CQbkK4PWoazS, false);
		if(!CQdA7cEvnIp.isMyControlObject()) return true;
		sq_SetMyShake(CQdA7cEvnIp, 3, 360);
		sq_flashScreen(CQdA7cEvnIp,0, 0, 300, 15, sq_RGB(255, 255, 255), GRAPHICEFFECT_DODGE, ENUM_DRAWLAYER_BOTTOM);	
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYOF108BEADS,po_onKeyFrameFlag_RosaryOf108Beads);


function po_onAttack_RosaryOf108Beads(CQF6qzwx9, CQgC3tj6wUm, CQmSpDMIHG, CQJi22AwY1tg)
{
	onAttack_TalismanChange(CQF6qzwx9, CQgC3tj6wUm, CQmSpDMIHG, CQJi22AwY1tg)
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYOF108BEADS, po_onAttack_RosaryOf108Beads);

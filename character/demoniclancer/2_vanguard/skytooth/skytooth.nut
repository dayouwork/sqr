
function checkExecutableSkill_SkyTooth(CQE14bPeNWd)
{
	if (!CQE14bPeNWd) return false;
	local CQ4JQpwl = CQE14bPeNWd.sq_IsUseSkill(SKILL_SKYTOOTH);
	
	if (CQ4JQpwl)
	{
		CQE14bPeNWd.sq_IntVectClear();
		CQE14bPeNWd.sq_IntVectPush(0);
		CQE14bPeNWd.sq_AddSetStatePacket(STATE_SKYTOOTH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SkyTooth(CQQs4LjZJl)
{
	if (!CQQs4LjZJl) return false;
	return true;
}

function onSetState_SkyTooth(CQLrE7G, CQlYhYyqO, CQIRGix44kN, CQ72nH5J)
{
	if(!CQLrE7G) return;
	local CQrKM5JoXH = CQLrE7G.sq_GetVectorData(CQIRGix44kN, 0);
	CQLrE7G.setSkillSubState(CQrKM5JoXH);
	local CQCLuxi = sq_GetSkillLevel(CQLrE7G, SKILL_SKYTOOTH);
	CQLrE7G.getVar("MirageSub").setBool(0, true);

	CQLrE7G.sq_StopMove();
	switch(CQrKM5JoXH)
	{
	case 0:
		CQLrE7G.sq_PlaySound("DL_SKYTOOTH_01");
		
		CQLrE7G.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SKYTOOTH][0]);
		CQLrE7G.sq_SetCurrentAttackInfo(ATK_9_SKYTOOTHGRABSWING);
		CQLrE7G.sq_SetCurrentAttackBonusRate(CQLrE7G.sq_GetBonusRateWithPassive(SKILL_SKYTOOTH, STATE_SKYTOOTH, 0,1.0));
		
		local CQcPNtf1D = sq_GetCurrentAttackInfo(CQLrE7G);
		if(!CQcPNtf1D) break;
		sq_SetCurrentAttackeDamageAct(CQcPNtf1D, 2);
		sq_SetCurrentAttacknUpForce(CQcPNtf1D, 300);
		
		CQLrE7G.getVar("DemonicLancerDamagers").clear_obj_vector();
		CQLrE7G.getVar("MirageInfo").clear_vector();
		CQLrE7G.getVar("MirageInfo").push_vector(CQLrE7G.sq_GetBonusRateWithPassive(SKILL_SKYTOOTH, STATE_SKYTOOTH, 0,1.0));
		CQLrE7G.getVar("MirageInfo").push_vector(CQLrE7G.sq_GetBonusRateWithPassive(SKILL_SKYTOOTH, STATE_SKYTOOTH, 1,1.0));
		CQLrE7G.getVar("MirageInfo").push_vector(CQLrE7G.sq_GetBonusRateWithPassive(SKILL_SKYTOOTH, STATE_SKYTOOTH, 2,1.0));
		
		break;
	case 1:
		CQLrE7G.sq_PlaySound("DL_SKYTOOTH_02");
		
		CQLrE7G.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SKYTOOTH][1]);
		CQLrE7G.sq_SetCurrentAttackInfo(ATK_9_SKYTOOTHGRABUPPER);
		CQLrE7G.sq_SetCurrentAttackBonusRate(CQLrE7G.sq_GetBonusRateWithPassive(SKILL_SKYTOOTH, STATE_SKYTOOTH, 1,1.0));
		
		local CQcPNtf1D = sq_GetCurrentAttackInfo(CQLrE7G);
		if(!CQcPNtf1D) break;
		sq_SetCurrentAttackeDamageAct(CQcPNtf1D, 2);
		sq_SetCurrentAttacknBackForce(CQcPNtf1D, 200);
		sq_SetCurrentAttacknUpForce(CQcPNtf1D, 500);
		break;
	case 2:
		CQLrE7G.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SKYTOOTH][2]);
		CQLrE7G.sq_SetCurrentAttackInfo(ATK_9_SKYTOOTHGRABSPEARTHROW);
		CQLrE7G.sq_SetCurrentAttackBonusRate(CQLrE7G.sq_GetBonusRateWithPassive(SKILL_SKYTOOTH, STATE_SKYTOOTH, 2,1.0));
		break;
	}
	DemonicLancerSetStaticSpeed(CQLrE7G);
}

function onEndCurrentAni_SkyTooth(CQdnd2sb)
{
	if(!CQdnd2sb) return;
	if(!CQdnd2sb.isMyControlObject()) return;
	local CQyjATmfMy = CQdnd2sb.getSkillSubState();
	switch(CQyjATmfMy)
	{
	case 2:
		CQdnd2sb.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQdnd2sb.sq_IntVectClear();
		CQdnd2sb.sq_IntVectPush(CQyjATmfMy + 1);
		CQdnd2sb.sq_AddSetStatePacket(STATE_SKYTOOTH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_SkyTooth(CQsiqyxdt, CQ4vSzkt)
{
	if (!CQsiqyxdt) return false;
	local CQoAeMrc = CQsiqyxdt.getSkillSubState();
	local CQ2u6jTVtX = sq_GetSkillLevel(CQsiqyxdt, SKILL_SKYTOOTH);
	local CQmUeQ3 = CQsiqyxdt.getVar("DemonicLancerSpeedRate").getFloat(0);
	switch(CQ4vSzkt)
	{
	case 400:
		sq_AddDrawOnlyAniFromParent(CQsiqyxdt, "character/demoniclancer/effect/animation/skytooth/skytooth01_slash.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQmUeQ3);
		if(CQsiqyxdt.isMyControlObject())	sq_SetMyShake(CQsiqyxdt, 4, 200);
		break;
	case 401:
		sq_AddDrawOnlyAniFromParent(CQsiqyxdt, "character/demoniclancer/effect/animation/skytooth/skytooth02_slash.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQmUeQ3);
		sq_AddDrawOnlyAniFromParent(CQsiqyxdt, "character/demoniclancer/effect/animation/skytooth/skytooth02_dust01.ani", 0 , -1,0);
		if(CQsiqyxdt.isMyControlObject())	sq_SetMyShake(CQsiqyxdt, 2, 200);
		break;
	case 402:
		if(CQoAeMrc == 0)
		{
			sq_AddDrawOnlyAniFromParent(CQsiqyxdt, "character/demoniclancer/effect/animation/skytooth/skytooth01_dust01.ani", 0 , -1,0);
			sq_AddDrawOnlyAniFromParent(CQsiqyxdt, "character/demoniclancer/effect/animation/skytooth/skytooth01_dust02.ani", 0 , -1,0);
		}
		else if(CQoAeMrc == 1)
			sq_AddDrawOnlyAniFromParent(CQsiqyxdt, "character/demoniclancer/effect/animation/skytooth/skytooth02_dust02.ani", 0 , -1,0);
		break;
	case 403:
		sq_AddDrawOnlyAniFromParent(CQsiqyxdt, "character/demoniclancer/effect/animation/skytooth/skytooth03_last02.ani", 0 , 0, 63);
		if(CQsiqyxdt.isMyControlObject())	sq_SetMyShake(CQsiqyxdt, 4, 200);
		break;
	case 404:
		sq_AddDrawOnlyAniFromParent(CQsiqyxdt, "character/demoniclancer/effect/animation/skytooth/skytooth03_last01.ani", 65, 0, 97).getCurrentAnimation().setSpeedRate(CQmUeQ3);
		if(CQsiqyxdt.isMyControlObject())	
		{
			sq_flashScreen(CQsiqyxdt,0, 80, 0, 102, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, 6);	
			sq_SetMyShake(CQsiqyxdt, 8, 350);	
		}
		break;
	case 405:
		sq_AddDrawOnlyAniFromParent(CQsiqyxdt, "character/demoniclancer/effect/animation/skytooth/skytooth03_wind.ani", 0 , 0, 0);
		break;
	}
	return true;
}

function onProcCon_SkyTooth(CQJk6OFen)
{
	if(!CQJk6OFen) return;
	
	ForceUse_DemonicLancerMirage(CQJk6OFen);	
}

function onAttack_SkyTooth(CQk6aVt7AL1, CQaCkRzL, CQ5SJm4aop, CQwimap)
{
	if(!CQk6aVt7AL1) return;
	CQk6aVt7AL1.getVar("DemonicLancerDamagers").push_obj_vector(CQaCkRzL);
	
	local CQZm1Xb3w = CQk6aVt7AL1.getSkillSubState();
	switch(CQZm1Xb3w)
	{
	case 2:
		if(CQaCkRzL.getState() != STATE_DOWN || CQaCkRzL.getZPos() == 0) break;
		local CQzlid9HHiG = CQaCkRzL.getCurrentAnimation() ? sq_GetHeightObject(CQaCkRzL)/2:20;
		local CQI81bZ = sq_AddDrawOnlyAniFromParent(CQaCkRzL, "character/demoniclancer/effect/animation/skytooth/skytooth_monterhit.ani", 0, 0,CQzlid9HHiG);
		sq_moveWithParent(CQaCkRzL, CQI81bZ);
		break;
	}
}



function po_setCustomData_SkyTooth(CQ79ipEhI, CQrNRLUG3yw)
{
	local CQCGS7Mi = CQrNRLUG3yw.readDword();			
	local CQcEYYAbXx = CQrNRLUG3yw.readDword();		
	local CQAwVue = CQrNRLUG3yw.readDword();			
	
	CQ79ipEhI.getVar().push_vector(CQrNRLUG3yw.readDword());	
	CQ79ipEhI.getVar().push_vector(CQrNRLUG3yw.readDword());	
	CQ79ipEhI.getVar().push_vector(CQrNRLUG3yw.readDword());	

	local CQdxWHkSS = CQrNRLUG3yw.readFloat();			
	CQ79ipEhI.getVar().setFloat(0, CQdxWHkSS);				
	if(CQ79ipEhI.isMyControlObject())
	{
		local CQyd851t7lz = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQyd851t7lz);
		sq_IntVectorPush(CQyd851t7lz, CQAwVue);
		CQ79ipEhI.addSetStatePacket(10 + CQcEYYAbXx, CQyd851t7lz, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SKYTOOTH, po_setCustomData_SkyTooth);


function po_setState_SkyTooth(CQNMrzS9, CQgH7tcCNK, CQoaIF6Ox)
{
	local CQ2el2Jxapt = CQNMrzS9.getTopCharacter();
	if(!CQ2el2Jxapt) 
	{
		if(CQNMrzS9.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQNMrzS9);
		return;
	}
    switch(CQgH7tcCNK)
    {
    case 10:
		DemonicLancerPassiveObjectSetAlpha(CQNMrzS9, CQoaIF6Ox, CQ2el2Jxapt, ANI_9_SKYTOOTH01_BODY + 75);
		
		local CQmcLTo6 = sq_GetCustomAttackInfo(CQNMrzS9, 35);
		sq_SetCurrentAttackBonusRate(CQmcLTo6, CQNMrzS9.getVar().get_vector(0));
		sq_SetCurrentAttackeDamageAct(CQmcLTo6, 2);
		sq_SetCurrentAttacknUpForce(CQmcLTo6, 300);
		sq_SetCurrentAttackInfo(CQNMrzS9, CQmcLTo6);
		
        break;
    case 11:
        DemonicLancerPassiveObjectSetAlpha(CQNMrzS9, CQoaIF6Ox, CQ2el2Jxapt, ANI_9_SKYTOOTH02_BODY + 75);
		
		local CQmcLTo6 = sq_GetCustomAttackInfo(CQNMrzS9, 36);
		sq_SetCurrentAttackBonusRate(CQmcLTo6, CQNMrzS9.getVar().get_vector(1));
		sq_SetCurrentAttackeDamageAct(CQmcLTo6, 2);
		sq_SetCurrentAttacknBackForce(CQmcLTo6, 200);
		sq_SetCurrentAttacknUpForce(CQmcLTo6, 300);
		sq_SetCurrentAttackInfo(CQNMrzS9, CQmcLTo6);
		
        break;
    case 12:
		DemonicLancerPassiveObjectSetAlpha(CQNMrzS9, CQoaIF6Ox, CQ2el2Jxapt, ANI_9_SKYTOOTH03_BODY + 75);
		
		local CQmcLTo6 = sq_GetCustomAttackInfo(CQNMrzS9, 34);
		sq_SetCurrentAttackBonusRate(CQmcLTo6, CQNMrzS9.getVar().get_vector(2));
		sq_SetCurrentAttackInfo(CQNMrzS9, CQmcLTo6);
		
        break;
    case 13:
		sq_AddDrawOnlyAniFromParent(CQNMrzS9, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQNMrzS9.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQNMrzS9);
        break;
    }
	
	for(local CQaKqMIkn = 0; CQaKqMIkn < CQ2el2Jxapt.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQaKqMIkn++)
	{
		local CQ5I3hq3AfY = CQ2el2Jxapt.getVar("DemonicLancerDamagers").get_obj_vector(CQaKqMIkn);
		CQ5I3hq3AfY = sq_GetCNRDObjectToCollisionObject(CQ5I3hq3AfY);
		if(!CQ5I3hq3AfY) continue;
		sq_AddHitObject(CQNMrzS9, CQ5I3hq3AfY);
		CQ2el2Jxapt.getVar("DemonicLancerDamagers").remove_obj_vector(CQ5I3hq3AfY);
	}
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SKYTOOTH, po_setState_SkyTooth);


function po_onEndCurrentAni_SkyTooth(CQwWoQgE)
{
    local CQZvgOBUiV = CQwWoQgE.getState();
    switch(CQZvgOBUiV)
    {
    case 13:
        if(CQwWoQgE.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQwWoQgE);
        break;
    default:
        if(CQwWoQgE.isMyControlObject())
            CQwWoQgE.addSetStatePacket(CQZvgOBUiV + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SKYTOOTH, po_onEndCurrentAni_SkyTooth);


function po_onKeyFrameFlag_SkyTooth(CQzbFVO, CQOhbRQGQ)
{
	local CQ84Nm3uGZd = CQzbFVO.getVar().getFloat(0);
	local CQWZtaGR = CQzbFVO.getState();
	switch(CQOhbRQGQ)
	{
	case 400:
		sq_AddDrawOnlyAniFromParent(CQzbFVO, "character/demoniclancer/effect/animation/skytooth/skytooth01_slash.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQ84Nm3uGZd);
		if(CQzbFVO.isMyControlObject())	sq_SetMyShake(CQzbFVO, 4, 200);
		break;
	case 401:
		sq_AddDrawOnlyAniFromParent(CQzbFVO, "character/demoniclancer/effect/animation/skytooth/skytooth02_slash.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQ84Nm3uGZd);
		sq_AddDrawOnlyAniFromParent(CQzbFVO, "character/demoniclancer/effect/animation/skytooth/skytooth02_dust01.ani", 0 , -1,0);
		if(CQzbFVO.isMyControlObject())	sq_SetMyShake(CQzbFVO, 2, 200);
		break;
	case 402:
		if(CQWZtaGR == 10)
		{
			sq_AddDrawOnlyAniFromParent(CQzbFVO, "character/demoniclancer/effect/animation/skytooth/skytooth01_dust01.ani", 0 , -1,0);
			sq_AddDrawOnlyAniFromParent(CQzbFVO, "character/demoniclancer/effect/animation/skytooth/skytooth01_dust02.ani", 0 , -1,0);
		}
		else if(CQWZtaGR == 11)
			sq_AddDrawOnlyAniFromParent(CQzbFVO, "character/demoniclancer/effect/animation/skytooth/skytooth02_dust02.ani", 0 , -1,0);
		break;
	case 403:
		sq_AddDrawOnlyAniFromParent(CQzbFVO, "character/demoniclancer/effect/animation/skytooth/skytooth03_last02.ani", 0 , 0, 63);
		if(CQzbFVO.isMyControlObject())	sq_SetMyShake(CQzbFVO, 4, 200);
		break;
	case 404:
		sq_AddDrawOnlyAniFromParent(CQzbFVO, "character/demoniclancer/effect/animation/skytooth/skytooth03_last01.ani", 65, 0, 97).getCurrentAnimation().setSpeedRate(CQ84Nm3uGZd);
		if(CQzbFVO.isMyControlObject())	
		{
			sq_flashScreen(CQzbFVO,0, 80, 0, 102, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, 6);	
			sq_SetMyShake(CQzbFVO, 8, 350);	
		}
		break;
	case 405:
		sq_AddDrawOnlyAniFromParent(CQzbFVO, "character/demoniclancer/effect/animation/skytooth/skytooth03_wind.ani", 0 , 0, 0);
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SKYTOOTH,po_onKeyFrameFlag_SkyTooth);


function po_onAttack_SkyTooth(CQVPBXyNsa, CQYyt9x, CQSn9b5Yt, CQfjPpH9ZpB)
{
 local CQu6zKnC = CQVPBXyNsa.getState();
    switch(CQu6zKnC)
    {
    case 12:
		if(CQYyt9x.getState() != STATE_DOWN || CQYyt9x.getZPos() == 0) break;
		local CQMCZ7drAg = CQYyt9x.getCurrentAnimation() ? sq_GetHeightObject(CQYyt9x)/2:20;
		local CQhSwYXz6 = sq_AddDrawOnlyAniFromParent(CQYyt9x, "character/demoniclancer/effect/animation/skytooth/skytooth_monterhit.ani", 0, 0,CQMCZ7drAg);
		sq_moveWithParent(CQYyt9x, CQhSwYXz6);
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_SKYTOOTH, po_onAttack_SkyTooth);

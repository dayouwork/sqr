
function checkExecutableSkill_BlessOfProtection(CQ8Ku5CPO)
{
	if (!CQ8Ku5CPO) return false;
	local CQWIdzsrjr2 = CQ8Ku5CPO.sq_IsUseSkill(SKILL_BLESSOFPROTECTION);
	
	if (CQWIdzsrjr2)
	{
		CQ8Ku5CPO.sq_IntVectClear();
		CQ8Ku5CPO.sq_IntVectPush(0);
		CQ8Ku5CPO.sq_AddSetStatePacket(STATE_BLESSOFPROTECTION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BlessOfProtection(CQVWytmz)
{
	if (!CQVWytmz) return false;
	return true;
}

function onSetState_BlessOfProtection(CQYvdFRZ76, CQSgA2VsqwO4, CQf3xTrQF, CQuLXrl4z4J)
{
    if(!CQYvdFRZ76) return;
    local CQMOeA3J = CQYvdFRZ76.sq_GetVectorData(CQf3xTrQF, 0);
    CQYvdFRZ76.setSkillSubState(CQMOeA3J);
    local CQnt6MFqMH = sq_GetSkillLevel(CQYvdFRZ76, SKILL_BLESSOFPROTECTION);

    switch(CQMOeA3J)
    {
    case 0:
        CQYvdFRZ76.sq_StopMove();
        CQYvdFRZ76.sq_PlaySound("PW_BLESSPROTECTION");

        CQYvdFRZ76.sq_SetCurrentAnimation(ANI_6_BLESSOFPROTECTIONCAST_BODY);

        local CQpyshthr2rY  = sq_GetCastTime(CQYvdFRZ76, SKILL_BLESSOFPROTECTION, CQnt6MFqMH);
        local CQ3U5Qz1Kn5 = sq_GetCurrentAnimation(CQYvdFRZ76);
        local CQqkaOLo = CQ3U5Qz1Kn5.getDelaySum(false);
        local CQK6kVpnPf = CQqkaOLo.tofloat() / CQpyshthr2rY.tofloat();
        CQYvdFRZ76.sq_SetStaticSpeedInfo(4, 4, 1000, 1000, CQK6kVpnPf, CQK6kVpnPf);
        sq_StartDrawCastGauge(CQYvdFRZ76, CQqkaOLo, true);
        break;
    case 1:
        CQYvdFRZ76.sq_SetCurrentAnimation(ANI_6_BLESSOFPROTECTIONSTART_BODY);

        local CQTCJRbf5vSB = CQYvdFRZ76.sq_GetIntData(SKILL_BLESSOFPROTECTION, 0) / 2;					
        local CQsSmm9Di = sq_GetLevelData(CQYvdFRZ76, SKILL_BLESSOFPROTECTION, 0, CQnt6MFqMH);	
        local CQ6i1aZyV9Z = getBasicMagicAttack_ATPriest(CQYvdFRZ76);		
		
		local CQemiXac = 1.0;		
		local CQXT19jVGO = "character/atpriest/_1crusader/holylight/ap_holylight.nut";	
		local CQx7ibMP96yk = CNSquirrelAppendage.sq_GetAppendage(CQYvdFRZ76, CQXT19jVGO);		
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQYvdFRZ76, CQXT19jVGO))
		{
			CQemiXac += CQx7ibMP96yk.getVar().get_vector(0)*0.01;
		}
		
		local CQPVRpAew = CQYvdFRZ76.sq_GetIntData(SKILL_BLESSOFPROTECTION, 1)*0.01;				
		
        local CQ9DSKe71KI = sq_GetLevelData(CQYvdFRZ76, SKILL_BLESSOFPROTECTION, 6, CQnt6MFqMH)*CQemiXac + CQ6i1aZyV9Z*CQemiXac; 
        local CQtoY7kZ = sq_GetLevelData(CQYvdFRZ76, SKILL_BLESSOFPROTECTION, 7, CQnt6MFqMH)*CQemiXac + CQ6i1aZyV9Z*CQemiXac; 
        local CQBqVY1wLm = sq_GetLevelData(CQYvdFRZ76, SKILL_BLESSOFPROTECTION, 2, CQnt6MFqMH)*CQemiXac + CQ6i1aZyV9Z*CQemiXac; 
        local CQvlWuuThHvW = sq_GetLevelData(CQYvdFRZ76, SKILL_BLESSOFPROTECTION, 3, CQnt6MFqMH)*CQemiXac + CQ6i1aZyV9Z*CQemiXac; 
        local CQD87Hc4y = sq_GetLevelData(CQYvdFRZ76, SKILL_BLESSOFPROTECTION, 4, CQnt6MFqMH)*CQemiXac; 
        local CQRNr56a6ns = sq_GetLevelData(CQYvdFRZ76, SKILL_BLESSOFPROTECTION, 5, CQnt6MFqMH)*CQemiXac; 

        local CQiG7zKm = 0;			
        if(sq_GetSkillLevel(CQYvdFRZ76, SKILL_ZEALOFFAITH) > 0)
            CQiG7zKm = sq_GetIntData(CQYvdFRZ76, SKILL_ZEALOFFAITH, 1);

        local CQ1HItohDf = CQYvdFRZ76.getObjectManager();
        for(local CQUalDvHzvv1 = 0; CQUalDvHzvv1 < CQ1HItohDf.getCollisionObjectNumber(); ++CQUalDvHzvv1)
        {
            local CQEeK2ViE = CQ1HItohDf.getCollisionObject(CQUalDvHzvv1);
            local CQ4cqTIb = sq_GetDistanceObject(CQEeK2ViE, CQYvdFRZ76, false);
            if(CQEeK2ViE && CQYvdFRZ76.getTeam() == CQEeK2ViE.getTeam() && CQ4cqTIb <= CQTCJRbf5vSB && CQEeK2ViE.isObjectType(OBJECTTYPE_CHARACTER))
            {
                local CQQf3eqMer = "character/atpriest/_1crusader/blessofprotection/ap_blessofprotection.nut";
                local CQL1pAgSJOim = CNSquirrelAppendage.sq_AppendAppendage(CQEeK2ViE, CQYvdFRZ76, SKILL_BLESSOFPROTECTION, false, CQQf3eqMer, false);
              
				CQL1pAgSJOim.getVar().setFloat(0, CQPVRpAew);		
				CQL1pAgSJOim.getVar("info").clear_vector();
				CQL1pAgSJOim.getVar("info").push_vector(CQsSmm9Di + CQiG7zKm);		
				CQL1pAgSJOim.getVar("info").push_vector(CQ9DSKe71KI.tointeger());
				CQL1pAgSJOim.getVar("info").push_vector(CQtoY7kZ.tointeger());
				CQL1pAgSJOim.getVar("info").push_vector(CQBqVY1wLm.tointeger());
				CQL1pAgSJOim.getVar("info").push_vector(CQvlWuuThHvW.tointeger());
				CQL1pAgSJOim.getVar("info").push_vector(CQD87Hc4y.tointeger());
				CQL1pAgSJOim.getVar("info").push_vector(CQRNr56a6ns.tointeger());
                
              CQL1pAgSJOim.sq_SetValidTime(CQsSmm9Di + CQiG7zKm);
                CQL1pAgSJOim.setEnableIsBuff(true);
                CQL1pAgSJOim.setAppendCauseSkill(BUFF_CAUSE_SKILL, ENUM_CHARACTERJOB_ATPRIEST, SKILL_BLESSOFPROTECTION, CQnt6MFqMH);
                CNSquirrelAppendage.sq_Append(CQL1pAgSJOim, CQEeK2ViE, CQYvdFRZ76, true);
                CQL1pAgSJOim.setBuffIconImage(127);
                sq_AddDrawOnlyAniFromParent(CQYvdFRZ76, "character/priest/effect/animation/atblessofprotection/guard/guard_start.ani", 0, 0, 65);
				
            }
        }
        CQYvdFRZ76.sq_SetStaticSpeedInfo(2, 2, 1000, 1000, 1.0, 1.0);
        break;
    }
}

function onEndState_BlessOfProtection(CQlJ3MBtv, CQIsohOdOQP)
{
	if(!CQlJ3MBtv) return;
	sq_EndDrawCastGauge(CQlJ3MBtv);
}

function onEndCurrentAni_BlessOfProtection(CQ7rgQlV)
{
	if(!CQ7rgQlV) return;
	if(!CQ7rgQlV.isMyControlObject()) return;
	local CQrYFO4Wu4 = CQ7rgQlV.getSkillSubState();
	switch(CQrYFO4Wu4)
	{
	case 1:
		CQ7rgQlV.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ7rgQlV.sq_IntVectClear();
		CQ7rgQlV.sq_IntVectPush(CQrYFO4Wu4 + 1);
		CQ7rgQlV.sq_AddSetStatePacket(STATE_BLESSOFPROTECTION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_BlessOfProtection(CQCRbVGxCmUP, CQc2NRy7T, CQALtUxIFgW)
{
	if(!CQCRbVGxCmUP) return;
	if(CQc2NRy7T != SKILL_BLESSOFPROTECTION) return;
	local CQ9O9a5w = CQALtUxIFgW.readDword();
	
}


function checkExecutableSkill_ProtectionOfUriel(CQ1hsAos5Sh)
{
	if (!CQ1hsAos5Sh) return false;
	local CQU4TMvQ = CQ1hsAos5Sh.sq_IsUseSkill(SKILL_PROTECTIONOFURIEL);
	
	if (CQU4TMvQ)
	{
		CQ1hsAos5Sh.sq_AddSetStatePacket(STATE_PROTECTIONOFURIEL, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_ProtectionOfUriel(CQHXJh8kSW)
{
	if (!CQHXJh8kSW) return false;
	return true;
}

function onSetState_ProtectionOfUriel(CQVTyrM4e, CQe3LTCm, CQ4UmVgjBw2, CQQk1RB1)
{
	if(!CQVTyrM4e) return;
	CQVTyrM4e.sq_StopMove();
	CQVTyrM4e.getVar("BlessOfAngelSkill").setBool(SKILL_PROTECTIONOFURIEL , false);	
	CQVTyrM4e.getVar("ZealOfFaithSkills").setBool(SKILL_PROTECTIONOFURIEL , false);	
	CQVTyrM4e.sq_PlaySound("PW_BLESSPROTECTION");
	CQVTyrM4e.sq_SetCurrentAnimation(ANI_6_PROTECTIONOFURIEL_CAST_BODY);
	CQVTyrM4e.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_ProtectionOfUriel(CQL6imOFHk)
{
	if(!CQL6imOFHk) return;
	if(!CQL6imOFHk.isMyControlObject()) return;
	CQL6imOFHk.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_ProtectionOfUriel(CQlCRaQnfqOh, CQrSDXhfI, CQCivdGB)
{
	if(!CQlCRaQnfqOh) return;
	if(CQrSDXhfI != SKILL_PROTECTIONOFURIEL) return;
	local CQcmVbyyyi = CQCivdGB.readDword();
	
}

function onKeyFrameFlag_ProtectionOfUriel(CQATWpxYXFBE, CQd7VK58k)
{
	if (!CQATWpxYXFBE) return false;
	local CQyVW7HPDy5 = sq_GetSkillLevel(CQATWpxYXFBE, SKILL_PROTECTIONOFURIEL);
	switch(CQd7VK58k)
	{
	case 402:
		if(CQATWpxYXFBE.isMyControlObject())
		{
			sq_flashScreen(CQATWpxYXFBE,0, 60, 120, 63, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_COVER);
			
			local CQND8Yur = CQATWpxYXFBE.sq_GetPowerWithPassive(SKILL_PROTECTIONOFURIEL, STATE_PROTECTIONOFURIEL, 0,-1, 1.0);
			local CQbGIuclQ9 = CQATWpxYXFBE.sq_GetIntData(SKILL_PROTECTIONOFURIEL, 1);					
			local CQDElHXZNrS8 = CQATWpxYXFBE.sq_GetIntData(SKILL_PROTECTIONOFURIEL, 4);				
			local CQRwL5as = CQDElHXZNrS8.tofloat()/720.0;									
			
			local CQixQzUTa7 = CQATWpxYXFBE.sq_GetLevelData(SKILL_PROTECTIONOFURIEL, 2, CQyVW7HPDy5);	
			local CQ1d4tR4RwqI = CQATWpxYXFBE.sq_GetLevelData(SKILL_PROTECTIONOFURIEL, 3, CQyVW7HPDy5);	
			local CQUMqDVJW = CQATWpxYXFBE.sq_GetLevelData(SKILL_PROTECTIONOFURIEL, 4, CQyVW7HPDy5);	
			local CQHH32Iq4ky = CQATWpxYXFBE.sq_GetLevelData(SKILL_PROTECTIONOFURIEL, 5, CQyVW7HPDy5)/10;	
			
			CQATWpxYXFBE.sq_StartWrite();
			CQATWpxYXFBE.sq_WriteDword(SKILL_PROTECTIONOFURIEL);
			CQATWpxYXFBE.sq_WriteDword(CQND8Yur);
			CQATWpxYXFBE.sq_WriteDword(CQbGIuclQ9);
			CQATWpxYXFBE.sq_WriteDword(CQDElHXZNrS8);
			CQATWpxYXFBE.sq_WriteDword(CQixQzUTa7);
			CQATWpxYXFBE.sq_WriteDword(CQ1d4tR4RwqI);
			CQATWpxYXFBE.sq_WriteDword(CQUMqDVJW);
			CQATWpxYXFBE.sq_WriteDword(CQHH32Iq4ky);
			CQATWpxYXFBE.sq_WriteDword(CQyVW7HPDy5);
			CQATWpxYXFBE.sq_WriteDword(CQATWpxYXFBE.sq_GetIntData(SKILL_PROTECTIONOFURIEL, 3));	
			CQATWpxYXFBE.sq_WriteFloat(CQRwL5as);	
			CQATWpxYXFBE.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		return true;
	}
	return true;
}


function po_onTimeEvent_ProtectionOfUriel(CQjapTTh, CQEehe21AH, CQ4cFADoTgkM)
{
    local CQQfbMWbo = CQjapTTh.getState();
    switch(CQEehe21AH)
    {
    case 0:
        if(CQjapTTh.isMyControlObject())
            CQjapTTh.addSetStatePacket(CQQfbMWbo + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PROTECTIONOFURIEL, po_onTimeEvent_ProtectionOfUriel);


function po_onEndCurrentAni_ProtectionOfUriel(CQL1NhlfBFv)
{
    local CQlJyQ3D = CQL1NhlfBFv.getState();
    switch(CQlJyQ3D)
    {
    case 12:
        if(CQL1NhlfBFv.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQL1NhlfBFv);
        break;
    default:
        if(CQL1NhlfBFv.isMyControlObject())
            CQL1NhlfBFv.addSetStatePacket(CQlJyQ3D + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PROTECTIONOFURIEL, po_onEndCurrentAni_ProtectionOfUriel);









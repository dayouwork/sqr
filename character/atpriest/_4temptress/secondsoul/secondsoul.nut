
function checkExecutableSkill_SecondSoul(CQzGmCj3X)
{
	if (!CQzGmCj3X) return false;
	local CQOE2dMHmgp = CQzGmCj3X.sq_IsUseSkill(SKILL_SECONDSOUL);
	
	if (CQOE2dMHmgp)
	{
		CQzGmCj3X.sq_IntVectClear();
		CQzGmCj3X.sq_IntVectPush(CQzGmCj3X.sq_GetIntData(SKILL_SECONDSOUL, 3) == 150 ? 0:10);
		CQzGmCj3X.sq_AddSetStatePacket(STATE_SECONDSOUL, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SecondSoul(CQ8wonAU)
{
	if (!CQ8wonAU) return false;
	return true;
}

function onEndCurrentAni_SecondSoul(CQYxgErg8FAR)
{
	if(!CQYxgErg8FAR) return;
	if(!CQYxgErg8FAR.isMyControlObject()) return;
	local CQSdDLTME = CQYxgErg8FAR.getSkillSubState();
	switch(CQSdDLTME)
	{
	case 5:
	case 12:
		CQYxgErg8FAR.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQYxgErg8FAR.sq_IntVectClear();
		CQYxgErg8FAR.sq_IntVectPush(CQSdDLTME + 1);
		CQYxgErg8FAR.sq_AddSetStatePacket(STATE_SECONDSOUL, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_SecondSoul(CQfMv8JiMtL)
{
	if(!CQfMv8JiMtL) return;
	local CQuHDYiv = CQfMv8JiMtL.getSkillSubState();
	switch(CQuHDYiv)
	{
	case 2:
	case 4:
		local CQMaviYdK9 = sq_GetCurrentAnimation(CQfMv8JiMtL);
		local CQneBJ7SgrtQ = CQMaviYdK9.getDelaySum(false);
		local CQGWW5KWP = CQfMv8JiMtL.sq_GetStateTimer();
		local CQgv8xo94Ts = sq_GetAccel(CQuHDYiv == 2 ? 0:230, CQuHDYiv == 2 ? 230:0, CQGWW5KWP, CQneBJ7SgrtQ, CQuHDYiv == 2 ? true:false);
		sq_setCurrentAxisPos(CQfMv8JiMtL, 2, CQgv8xo94Ts);
		break;
	}
}

function onAttack_SecondSoul(CQogOyRCnwj3, CQ23zFVIC, CQmLZ3OzTjv, CQJOlTQ6)
{
	if(!CQogOyRCnwj3 || CQJOlTQ6)	return false;
	if(!CQ23zFVIC.isObjectType(17)) 	return false;
	local CQktLrhL9H = CQogOyRCnwj3.getSkillSubState();
	
	local CQabQSNQwg3c = "character/atpriest/_4temptress/secondsoul/ap_secondsoul.nut";
	local CQ5h4MtkH = CNSquirrelAppendage.sq_AppendAppendage(CQ23zFVIC, CQogOyRCnwj3, SKILL_SECONDSOUL, false, CQabQSNQwg3c, true);
	sq_HoldAndDelayDie(CQ23zFVIC, CQogOyRCnwj3, true, true, true, 0, 200, ENUM_DIRECTION_NEUTRAL, CQ5h4MtkH);
	CQogOyRCnwj3.getVar("SecondSoulDamager").push_obj_vector(CQ23zFVIC);
	return true;
}


function po_setCustomData_SecondSoul(CQw4pjz3YDf, CQZZhw4p)
{
    local CQzPGOGUht = sq_GetCustomAttackInfo(CQw4pjz3YDf, 103);
    sq_SetCurrentAttackBonusRate(CQzPGOGUht, CQZZhw4p.readDword());
    sq_SetCurrentAttackInfo(CQw4pjz3YDf, CQzPGOGUht);

	local CQOynBygtCJF = CQw4pjz3YDf.getCustomAnimation(153);
	local CQVnGgcFZ = CQZZhw4p.readDword() / 100.0;
	CQOynBygtCJF.setImageRateFromOriginal(CQVnGgcFZ, CQVnGgcFZ);
	CQOynBygtCJF.setAutoLayerWorkAnimationAddSizeRate(CQVnGgcFZ);
	sq_SetAttackBoundingBoxSizeRate(CQOynBygtCJF, CQVnGgcFZ, CQVnGgcFZ, CQVnGgcFZ);
	CQw4pjz3YDf.setCurrentAnimation(CQOynBygtCJF);
	
	sq_CreateDrawOnlyObject(CQw4pjz3YDf, "character/priest/effect/animation/atsecondsoul/boombottom_06.ani", 2, true);
	if(!CQw4pjz3YDf.isMyControlObject()) return;
	sq_flashScreen(CQw4pjz3YDf,0, 0, 800, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);
	sq_SetMyShake(CQw4pjz3YDf, 6, 350);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SECONDSOUL, po_setCustomData_SecondSoul);


function po_onEndCurrentAni_SecondSoul(CQYkbmXu)
{
	if(CQYkbmXu.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQYkbmXu);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SECONDSOUL, po_onEndCurrentAni_SecondSoul);


function po_onKeyFrameFlag_SecondSoul(CQS6NsaRSZ, CQfCyXUB7T6j)
{
	if(CQS6NsaRSZ.isMyControlObject() && CQfCyXUB7T6j == 401)
		sq_flashScreen(CQS6NsaRSZ,0, 100, 0, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SECONDSOUL,po_onKeyFrameFlag_SecondSoul);

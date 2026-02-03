
function checkExecutableSkill_DragonUpEx(CQitUsdDqORPR2)
{
	if (!CQitUsdDqORPR2) return false;
	local CQ1b1XXyNXA = CQitUsdDqORPR2.sq_IsUseSkill(SKILL_DRAGONUPEX);
	
	if (CQ1b1XXyNXA)
	{
		CQitUsdDqORPR2.sq_IntVectClear();
		CQitUsdDqORPR2.sq_IntVectPush(CQitUsdDqORPR2.sq_GetIntData(SKILL_DRAGONUPEX, 20) != 0 ? 10:0);	
		CQitUsdDqORPR2.sq_AddSetStatePacket(STATE_DRAGONUPEX, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DragonUpEx(CQUhidadxlxq2)
{
	if (!CQUhidadxlxq2) return false;
	return true;
}

function onSetState_DragonUpEx(CQH4fbjVas, CQjZSpMPR4md, CQEPYLAcWkM2BM, CQ4yV7e7LEy)
{
	if(!CQH4fbjVas) return;
	local CQlnrYkOn28XN = CQH4fbjVas.sq_GetVectorData(CQEPYLAcWkM2BM, 0);
	CQH4fbjVas.setSkillSubState(CQlnrYkOn28XN);
	local CQIjCi1eAhsD = sq_GetSkillLevel(CQH4fbjVas, SKILL_DRAGONUPEX);

	CQH4fbjVas.sq_StopMove();
	switch(CQlnrYkOn28XN)
	{
	case 0:
		CQH4fbjVas.sq_PlaySound("SW_SPOUT");
		CQH4fbjVas.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DRAGONUPEXCASTING);
		ChangQingMagicSword(CQH4fbjVas, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_DRAGONUPEXCASTING]);
		break;
	case 1:
		CQH4fbjVas.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DRAGONUPEXDASH);
		ChangQingMagicSword(CQH4fbjVas, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_DRAGONUPEXDASH]);
		CQH4fbjVas.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DRAGONUPDASH);
		
		local CQ7krHiT5ijpGT = CQH4fbjVas.sq_GetIntData(SKILL_DRAGONUPEX, 9);
		if(CQH4fbjVas.sq_GetInputDirection(0) != 4)
			CQ7krHiT5ijpGT = (CQH4fbjVas.sq_GetInputDirection(0) == CQH4fbjVas.getDirection()) ? (CQ7krHiT5ijpGT + 150):0;
		CQH4fbjVas.getVar("pos").clear_vector();
		CQH4fbjVas.getVar("pos").push_vector(CQH4fbjVas.getXPos());
		CQH4fbjVas.getVar("pos").push_vector(sq_GetDistancePos(CQH4fbjVas.getXPos(), CQH4fbjVas.getDirection(), CQ7krHiT5ijpGT));
		break;
	case 2:
		CQH4fbjVas.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DRAGONUPEXCUTTING);
		ChangQingMagicSword(CQH4fbjVas, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_DRAGONUPEXCUTTING]);
		CQH4fbjVas.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DRAGONUPCUTTING);
		CQH4fbjVas.sq_SetCurrentAttackBonusRate(CQH4fbjVas.sq_GetBonusRateWithPassive(SKILL_DRAGONUPEX, STATE_DRAGONUPEX, 0,1.0));
		
		if(CQH4fbjVas.isMyControlObject())
		{
			CQH4fbjVas.sq_StartWrite();
			CQH4fbjVas.sq_WriteDword(SKILL_DRAGONUPEX);
			CQH4fbjVas.sq_WriteDword(0);
			CQH4fbjVas.sq_WriteDword(CQH4fbjVas.sq_GetBonusRateWithPassive(SKILL_DRAGONUPEX, STATE_DRAGONUPEX, 1,1.0));	
			CQH4fbjVas.sq_WriteDword(CQH4fbjVas.sq_GetBonusRateWithPassive(SKILL_DRAGONUPEX, STATE_DRAGONUPEX, 2,1.0));	
			CQH4fbjVas.sq_WriteDword(CQH4fbjVas.sq_GetIntData(SKILL_DRAGONUPEX, 0));										
			CQH4fbjVas.sq_WriteDword(CQH4fbjVas.sq_GetIntData(SKILL_DRAGONUPEX, 14));										
			CQH4fbjVas.sq_SendCreatePassiveObjectPacket(24381, 0, 110, 0, 0);
			sq_flashScreen(CQH4fbjVas,80, 80, 80, 51, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		}
		break;
	case 10:	
		local CQ7krHiT5ijpGT = CQH4fbjVas.sq_GetIntData(SKILL_DRAGONUPEX, 9);
		if(CQH4fbjVas.sq_GetInputDirection(0) != 4)
			CQ7krHiT5ijpGT = (CQH4fbjVas.sq_GetInputDirection(0) == CQH4fbjVas.getDirection()) ? (CQ7krHiT5ijpGT + 150):0;
		CQH4fbjVas.getVar("pos").clear_vector();
		CQH4fbjVas.getVar("pos").push_vector(CQH4fbjVas.getXPos());
		CQH4fbjVas.getVar("pos").push_vector(sq_GetDistancePos(CQH4fbjVas.getXPos(), CQH4fbjVas.getDirection(), CQ7krHiT5ijpGT));
		
		CQH4fbjVas.sq_PlaySound("SW_SPOUT");
		CQH4fbjVas.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DRAGONUPEXFRONTDASH);
		ChangQingMagicSword(CQH4fbjVas, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_DRAGONUPEXFRONTDASH]);
		CQH4fbjVas.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DRAGONUPDASH);
		break;
	}
	CQH4fbjVas.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DragonUpEx(CQCCIz7aVvvYH)
{
	if(!CQCCIz7aVvvYH) return;
	if(!CQCCIz7aVvvYH.isMyControlObject()) return;
	local CQcDTtKmQy = CQCCIz7aVvvYH.getSkillSubState();
	switch(CQcDTtKmQy)
	{
	case 2:
	case 10:
		CQCCIz7aVvvYH.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQCCIz7aVvvYH.sq_IntVectClear();
		CQCCIz7aVvvYH.sq_IntVectPush(CQcDTtKmQy + 1);
		CQCCIz7aVvvYH.sq_AddSetStatePacket(STATE_DRAGONUPEX, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_DragonUpEx(CQAoKFo3GVw4)
{
	if(!CQAoKFo3GVw4) return;
	local CQ9qq2vHdc3CD = CQAoKFo3GVw4.getSkillSubState();
	switch(CQ9qq2vHdc3CD)
	{
	case 10:
		if(sq_GetCurrentFrameIndex(CQAoKFo3GVw4) < 2) break;
		local CQtl3TVosO = CQAoKFo3GVw4.getVar("pos").get_vector(0);
		local CQB8qrIg2Xfp = CQAoKFo3GVw4.getVar("pos").get_vector(1);
		local CQvB2AqMvlPwOG = sq_GetCurrentAnimation(CQAoKFo3GVw4);
		local CQDFoMgDZsl = CQvB2AqMvlPwOG.getDelaySum(2, 9);
		local CQRpgjNvj4KgP = CQAoKFo3GVw4.sq_GetStateTimer() - CQvB2AqMvlPwOG.getDelaySum(0, 1);
		local CQiQFQPdSk = sq_GetUniformVelocity(CQtl3TVosO, CQB8qrIg2Xfp, CQRpgjNvj4KgP, CQDFoMgDZsl);
		if(CQAoKFo3GVw4.isMovablePos(CQiQFQPdSk, CQAoKFo3GVw4.getYPos()))
			sq_setCurrentAxisPos(CQAoKFo3GVw4, 0, CQiQFQPdSk);
		break;
	case 1:
		local CQtl3TVosO = CQAoKFo3GVw4.getVar("pos").get_vector(0);
		local CQB8qrIg2Xfp = CQAoKFo3GVw4.getVar("pos").get_vector(1);
		local CQvB2AqMvlPwOG = sq_GetCurrentAnimation(CQAoKFo3GVw4);
		local CQDFoMgDZsl = CQvB2AqMvlPwOG.getDelaySum(false);
		local CQRpgjNvj4KgP = CQAoKFo3GVw4.sq_GetStateTimer();
		local CQiQFQPdSk = sq_GetUniformVelocity(CQtl3TVosO, CQB8qrIg2Xfp, CQRpgjNvj4KgP, CQDFoMgDZsl);
		if(CQAoKFo3GVw4.isMovablePos(CQiQFQPdSk, CQAoKFo3GVw4.getYPos()))
			sq_setCurrentAxisPos(CQAoKFo3GVw4, 0, CQiQFQPdSk);
		break;
	}
}

function onAttack_DragonUpEx(CQlrOdE6rAc, CQIYzbnLKVX7Y, CQ7RZpfEbx, CQr2wKCkPO2H)
{
	if(!CQlrOdE6rAc || CQr2wKCkPO2H)	return false;
	local CQCKL7s3kXusl2 = CQlrOdE6rAc.getSkillSubState();
	
	switch(CQCKL7s3kXusl2)
	{
	case 1:
		if(CQlrOdE6rAc.isMyControlObject())
		{
			CQlrOdE6rAc.sq_IntVectClear();
			CQlrOdE6rAc.sq_IntVectPush(CQCKL7s3kXusl2 + 1);
			CQlrOdE6rAc.sq_AddSetStatePacket(STATE_DRAGONUPEX, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 10:
		if(CQlrOdE6rAc.isMyControlObject())
		{
			CQlrOdE6rAc.sq_StartWrite();
			CQlrOdE6rAc.sq_WriteDword(SKILL_DRAGONUPEX);
			CQlrOdE6rAc.sq_WriteDword(1);
			CQlrOdE6rAc.sq_WriteDword(CQlrOdE6rAc.sq_GetBonusRateWithPassive(SKILL_DRAGONUPEX, STATE_DRAGONUPEX, 2,1.0));	
			CQlrOdE6rAc.sq_WriteDword(CQlrOdE6rAc.sq_GetIntData(SKILL_DRAGONUPEX, 14));										
			CQlrOdE6rAc.sq_SendCreatePassiveObjectPacket(24381, 0, 155, 1, 81);
			
			sq_flashScreen(CQlrOdE6rAc,80, 80, 80, 51, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			CQlrOdE6rAc.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		}
		break;
	}

	return true;
}

function onKeyFrameFlag_DragonUpEx(CQcIQYmGul9, CQAW4u1UCaOnz)
{
	if (!CQcIQYmGul9) return false;
	local CQdvEHSgq4 = sq_GetSkillLevel(CQcIQYmGul9, SKILL_DRAGONUPEX);
	local CQygj5rNFkH7 = CQcIQYmGul9.getSkillSubState();
	switch(CQAW4u1UCaOnz)
	{
	case 402:
		local CQN3GzTu9pbNjH = sq_AddDrawOnlyAniFromParent(CQcIQYmGul9, "passiveobject/changqing_751675335_new/atswordman/animation/atdragonup/horizon/atdragonuptalismanswordeffect_00.ani", 105,1,81);
		sq_moveWithParent(CQcIQYmGul9, CQN3GzTu9pbNjH);
		destroyObjectByVar(CQcIQYmGul9, "DragonUpExPool");
		CQcIQYmGul9.getVar("DragonUpExPool").push_obj_vector(CQN3GzTu9pbNjH);
		break;
	}
	return true;
}

function onEndState_DragonUpEx(CQbLnt2va2B, CQFOMFDN1nrK5)
{
	if(!CQbLnt2va2B) return;
	destroyObjectByVar(CQbLnt2va2B, "DragonUpExPool");
}

function onProcCon_DragonUpEx(CQgtn2vAWi)
{
	if(!CQgtn2vAWi) return;
	useDrawSwordSkillCount(CQgtn2vAWi, CQgtn2vAWi.getCurrentSkillIndex());	
	
}


function ChangQingATSwordmanFun1DragonUpEx(CQobMT8WLNpu, CQ2jyeL9hvgm2F)
{
	local CQm5dApXAAS = CQ2jyeL9hvgm2F.readDword();
	if(CQm5dApXAAS == 0)
	{
		local CQJXAMbI6Vxd3 = sq_GetCustomAttackInfo(CQobMT8WLNpu, 57);
		sq_SetCurrentAttackBonusRate(CQJXAMbI6Vxd3, CQ2jyeL9hvgm2F.readDword());
		sq_SetCurrentAttackInfo(CQobMT8WLNpu, CQJXAMbI6Vxd3);
		CQJXAMbI6Vxd3 = sq_GetCustomAttackInfo(CQobMT8WLNpu, 59);
		sq_SetCurrentAttackBonusRate(CQJXAMbI6Vxd3, CQ2jyeL9hvgm2F.readDword());
		
		CQobMT8WLNpu.getVar().push_vector(CQ2jyeL9hvgm2F.readDword());	
		CQobMT8WLNpu.getVar().push_vector(CQ2jyeL9hvgm2F.readDword());	
		
		if(CQobMT8WLNpu.isMyControlObject())
			CQobMT8WLNpu.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else
	{
		local CQJXAMbI6Vxd3 = sq_GetCustomAttackInfo(CQobMT8WLNpu, 61);
		sq_SetCurrentAttackBonusRate(CQJXAMbI6Vxd3, CQ2jyeL9hvgm2F.readDword());
		sq_SetCurrentAttackInfo(CQobMT8WLNpu, CQJXAMbI6Vxd3);
		
		local CQaSXQO5VOmK = CQobMT8WLNpu.getCustomAnimation(82);
		local CQZieOQKl61PND = CQ2jyeL9hvgm2F.readDword() / 100.0;
		CQaSXQO5VOmK.setImageRateFromOriginal(CQZieOQKl61PND, CQZieOQKl61PND);
		CQaSXQO5VOmK.setAutoLayerWorkAnimationAddSizeRate(CQZieOQKl61PND);
		sq_SetAttackBoundingBoxSizeRate(CQaSXQO5VOmK, CQZieOQKl61PND, CQZieOQKl61PND, CQZieOQKl61PND);
		CQobMT8WLNpu.setCurrentAnimation(CQaSXQO5VOmK);
	}

}


function ChangQingATSwordmanFun2DragonUpEx(CQzmXVhQplyuZ, CQOTeRNjda, CQ876mA2e4sz)
{
	switch(CQOTeRNjda)
	{
	case 10:
		local CQWVaaep2kkdH3 = CQzmXVhQplyuZ.getCustomAnimation(79);
		local CQVDkX5UvpG = 100 / 100.0;
		CQWVaaep2kkdH3.setImageRateFromOriginal(CQVDkX5UvpG, CQVDkX5UvpG);
		CQWVaaep2kkdH3.setAutoLayerWorkAnimationAddSizeRate(CQVDkX5UvpG);
		sq_SetAttackBoundingBoxSizeRate(CQWVaaep2kkdH3, CQVDkX5UvpG, CQVDkX5UvpG, CQVDkX5UvpG);
		CQzmXVhQplyuZ.setCurrentAnimation(CQWVaaep2kkdH3);
		break;
	case 11:
		sq_SetCurrentAttackInfoFromCustomIndex(CQzmXVhQplyuZ, 59);
		local CQWVaaep2kkdH3 = CQzmXVhQplyuZ.getCustomAnimation(80);
		local CQVDkX5UvpG = CQzmXVhQplyuZ.getVar().get_vector(1) / 100.0;
		CQWVaaep2kkdH3.setImageRateFromOriginal(CQVDkX5UvpG, CQVDkX5UvpG);
		CQWVaaep2kkdH3.setAutoLayerWorkAnimationAddSizeRate(CQVDkX5UvpG);
		sq_SetAttackBoundingBoxSizeRate(CQWVaaep2kkdH3, CQVDkX5UvpG, CQVDkX5UvpG, CQVDkX5UvpG);
		CQzmXVhQplyuZ.setCurrentAnimation(CQWVaaep2kkdH3);
		if(CQzmXVhQplyuZ.isMyControlObject())
			sq_SetMyShake(CQzmXVhQplyuZ, 5, 500);
		break;
	}
}


function ChangQingATSwordmanFun4DragonUpEx(CQfl2pcuuiwS, CQu9UK6fCN4pDJ, CQNN17JBmYo)
{
	switch(CQu9UK6fCN4pDJ)
	{
	case 0:
		local CQbGiYUADAfc = CQfl2pcuuiwS.getVar().get_vector(0);
		if(CQNN17JBmYo > CQbGiYUADAfc) break;
		CQfl2pcuuiwS.resetHitObjectList();
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3DragonUpEx(CQFERufczVPgOu)
{
	local CQgwDHV8Exz = CQFERufczVPgOu.getState();
	switch(CQgwDHV8Exz)
	{
	case 10:
		if(CQFERufczVPgOu.isMyControlObject())
			CQFERufczVPgOu.addSetStatePacket(CQgwDHV8Exz + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQFERufczVPgOu.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQFERufczVPgOu);
		break;
	}
}


function ChangQingATSwordmanFun7DragonUpEx(CQoxY4IXMIKXt)
{
	local CQ2dVzqrr6 = CQoxY4IXMIKXt.getState();
	switch(CQ2dVzqrr6)
	{
	case 10:
		if(CQoxY4IXMIKXt.getCurrentAnimation().GetCurrentFrameIndex() >= 17 && CQoxY4IXMIKXt.isMyControlObject())
			CQoxY4IXMIKXt.addSetStatePacket(CQ2dVzqrr6 + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun5DragonUpEx(CQmfWtglKlNp, CQJ1VDD5gatwwy)
{
	local CQkJr2WsP37 = CQmfWtglKlNp.getState();
	switch(CQJ1VDD5gatwwy)
	{
	case 407:
		local CQas7Tlq5magr = CQmfWtglKlNp.getVar().get_vector(0);
		CQmfWtglKlNp.setTimeEvent(0, CQmfWtglKlNp.getCurrentAnimation().getDelaySum(7, 17)/CQas7Tlq5magr, CQas7Tlq5magr, true);
		if(CQmfWtglKlNp.isMyControlObject())
			sq_flashScreen(CQmfWtglKlNp,80, 80, 80, 51, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		return true;
	}
	return true;
}

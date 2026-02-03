
function checkExecutableSkill_StraightShot(CQW3EQ1HJvAMX)
{
	if (!CQW3EQ1HJvAMX) return false;
	local CQVL4ISmvy = CQW3EQ1HJvAMX.sq_IsUseSkill(SKILL_STRAIGHTSHOT);
	
	if (CQVL4ISmvy)
	{
		CQW3EQ1HJvAMX.getVar("deepDuskUse").setBool(0, false);
		CQW3EQ1HJvAMX.sq_IntVectClear();
		CQW3EQ1HJvAMX.sq_IntVectPush(0);
		CQW3EQ1HJvAMX.sq_AddSetStatePacket(STATE_STRAIGHTSHOT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_StraightShot(CQfOEVrhOVKICn)
{
	if (!CQfOEVrhOVKICn) return false;
	return true;
}

function onSetState_StraightShot(CQuthfTG4cU, CQMbGU2iuOMUV, CQnhnaibCX, CQG4MZYMql79)
{
	if(!CQuthfTG4cU) return;
	local CQhZy97SFsaMLv = CQuthfTG4cU.sq_GetVectorData(CQnhnaibCX, 0);
	CQuthfTG4cU.setSkillSubState(CQhZy97SFsaMLv);
	local CQpPdbKt94j = sq_GetSkillLevel(CQuthfTG4cU, SKILL_STRAIGHTSHOT);

	CQuthfTG4cU.sq_StopMove();
	switch(CQhZy97SFsaMLv)
	{
	case 0:
		CQuthfTG4cU.getVar("extraRate").setFloat(0, 0.0);
		CQuthfTG4cU.sq_PlaySound("STRAIGHTSHOT_READY");
		CQuthfTG4cU.sq_SetCurrentAnimation(ATSWORDMAN_ANI_STRAIGHTSHOTCAST_BODY);
		Body5Blade(CQuthfTG4cU, "STRAIGHTSHOTCAST_BODY");
		CQuthfTG4cU.setShowEquipmentLayer(10, false);
		changQingSetAnimationATSwordman(CQuthfTG4cU, "extraRate");
		
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQuthfTG4cU, "character/swordman/effect/animation/atlicense/licenseback_00.ani", 0, 0, 0), CQuthfTG4cU.getVar("aniSpeedRate").getFloat(0));
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQuthfTG4cU, "character/swordman/effect/animation/atlicense/licensefront_00.ani", 0, 0, 0), CQuthfTG4cU.getVar("aniSpeedRate").getFloat(0));
		CQuthfTG4cU.getVar("straightShotDamager").clear_obj_vector();
		if(CQuthfTG4cU.isMyControlObject())
			sq_flashScreen(CQuthfTG4cU,150, 500, 200, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 1:
		CQuthfTG4cU.sq_SetCurrentAnimation(ATSWORDMAN_ANI_STRAIGHTSHOTATTACK_BODY);
		Body5Blade(CQuthfTG4cU, "STRAIGHTSHOTATTACK_BODY");
		changQingSetAnimationATSwordman(CQuthfTG4cU, "extraRate");
		
		local CQ3yyoodakFOO = 0;
		for(local CQqndKbCMp = 0; CQqndKbCMp < CQuthfTG4cU.getVar("licenseInfo").size_vector(); CQqndKbCMp++)
			CQ3yyoodakFOO += CQuthfTG4cU.getVar("licenseInfo").get_vector(CQqndKbCMp);
		local CQKjA7BOc2XU = CQuthfTG4cU.sq_GetBonusRateWithPassive(SKILL_STRAIGHTSHOT, STATE_STRAIGHTSHOT, 0,1.0) + CQ3yyoodakFOO;
		if(CQuthfTG4cU.sq_GetIntData(SKILL_STRAIGHTSHOT, 9) != 0 && CQ3yyoodakFOO > 0)	
			CQ3yyoodakFOO = (CQ3yyoodakFOO*1.05).tointeger();
		CQuthfTG4cU.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_STRAIGHTSHOT);
		CQuthfTG4cU.sq_SetCurrentAttackBonusRate(CQKjA7BOc2XU);
		
		sq_AddDrawOnlyAniFromParent(CQuthfTG4cU, "character/swordman/effect/animation/atstraightshot/attack/dashsmokeback_00.ani", 0, 0, 0);
		sq_AddDrawOnlyAniFromParent(CQuthfTG4cU, "character/swordman/effect/animation/atstraightshot/attack/dashsmokefront_02.ani", 0, 0, 0);
		
		local CQT6xcOxKnQQad = 0;
		if(CQuthfTG4cU.sq_GetInputDirection(0) == CQuthfTG4cU.getDirection())
		{
			CQT6xcOxKnQQad = CQuthfTG4cU.sq_GetIntData(SKILL_STRAIGHTSHOT, 0);
			sq_AddDrawOnlyAniFromParent(CQuthfTG4cU, "character/swordman/effect/animation/atstraightshot/rush/attacklineback_00.ani", CQT6xcOxKnQQad, 0, 0);
			sq_AddDrawOnlyAniFromParent(CQuthfTG4cU, "character/swordman/effect/animation/atstraightshot/rush/attacklinefront_02.ani", CQT6xcOxKnQQad, 0, 0);
			sq_AddDrawOnlyAniFromParent(CQuthfTG4cU, "character/swordman/effect/animation/atstraightshot/rush/rushsmokefront_01.ani", CQT6xcOxKnQQad, 0, 0);
		}
		CQuthfTG4cU.getVar("pos").clear_vector();
		CQuthfTG4cU.getVar("pos").push_vector(CQuthfTG4cU.getXPos());
		CQuthfTG4cU.getVar("pos").push_vector(sq_GetDistancePos(CQuthfTG4cU.getXPos(), CQuthfTG4cU.getDirection(), CQT6xcOxKnQQad));
		break;
	}
}

function onEndState_StraightShot(CQsCXuQ6gi3, CQ6SeGhLPNifs)
{
	if(!CQsCXuQ6gi3) return;
	if(CQ6SeGhLPNifs != STATE_STRAIGHTSHOT)
		CQsCXuQ6gi3.setShowEquipmentLayer(10, true);
	
}

function onAttack_StraightShot(CQeD64Nw5v,CQXoszPTUAOZ,CQxq5Wz3VVlAo9,CQPlaD4ElxJ)
{
	if(!CQeD64Nw5v || !CQXoszPTUAOZ || CQPlaD4ElxJ) return;
	if(CQeD64Nw5v.sq_GetIntData(SKILL_STRAIGHTSHOT, 9) == 0) return;	
	if(CQXoszPTUAOZ.isObjectType(17) && sq_IsHoldable(CQeD64Nw5v,CQXoszPTUAOZ) && !sq_IsFixture(CQXoszPTUAOZ))
	sq_MoveToAppendageForce(CQXoszPTUAOZ, CQeD64Nw5v, CQeD64Nw5v, 210, 0, CQXoszPTUAOZ.getZPos(), 20, true, CNSquirrelAppendage.sq_AppendAppendage(CQXoszPTUAOZ, CQeD64Nw5v, SKILL_STRAIGHTSHOT, false, "character/atswordman/5_blade/straightshot/ap_straightshot.nut", true));
	CQeD64Nw5v.getVar("straightShotDamager").push_obj_vector(CQXoszPTUAOZ);
}

function onEndCurrentAni_StraightShot(CQ98k2GmpOnQq)
{
	if(!CQ98k2GmpOnQq) return;
	if(!CQ98k2GmpOnQq.isMyControlObject()) return;
	local CQtBJku2d6 = CQ98k2GmpOnQq.getSkillSubState();
	switch(CQtBJku2d6)
	{
	case 1:
		CQ98k2GmpOnQq.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ98k2GmpOnQq.sq_IntVectClear();
		CQ98k2GmpOnQq.sq_IntVectPush(CQtBJku2d6 + 1);
		CQ98k2GmpOnQq.sq_AddSetStatePacket(STATE_STRAIGHTSHOT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_StraightShot(CQDFmecGwlrf)
{
	if(!CQDFmecGwlrf) return;
	local CQRp1P6iHs6 = CQDFmecGwlrf.getSkillSubState();
	switch(CQRp1P6iHs6)
	{
	case 1:
		local CQiQiNaRY4EZw = CQDFmecGwlrf.getVar("pos").get_vector(0);
		local CQ1zRhUNIk = CQDFmecGwlrf.getVar("pos").get_vector(1);
		local CQU9iqfShpSo = sq_GetUniformVelocity(CQiQiNaRY4EZw, CQ1zRhUNIk, CQDFmecGwlrf.sq_GetStateTimer(), sq_GetCurrentAnimation(CQDFmecGwlrf).getDelaySum(0, 0));
		if(CQDFmecGwlrf.isMovablePos(CQU9iqfShpSo, CQDFmecGwlrf.getYPos()))
			sq_setCurrentAxisPos(CQDFmecGwlrf, 0, CQU9iqfShpSo);
		break;
	}
}

function onKeyFrameFlag_StraightShot(CQHNfICYy2cQUb, CQjHSVs9XnZ)
{
	if (!CQHNfICYy2cQUb) return false;
	local CQpaYfmCmiqv = sq_GetSkillLevel(CQHNfICYy2cQUb, SKILL_STRAIGHTSHOT);
	local CQ3eVU1WDN1hf8 = CQHNfICYy2cQUb.getSkillSubState();
	switch(CQjHSVs9XnZ)
	{
	case 401:	
		for(local CQqcWaDz8vy = 0; CQqcWaDz8vy < CQHNfICYy2cQUb.getVar("straightShotDamager").get_obj_vector_size(); CQqcWaDz8vy++)
		{
			local CQKf7ZW6EA9VR = CQHNfICYy2cQUb.getVar("straightShotDamager").get_obj_vector(CQqcWaDz8vy);
			CQKf7ZW6EA9VR = sq_GetCNRDObjectToCollisionObject(CQKf7ZW6EA9VR);
			if(!CQKf7ZW6EA9VR) continue;
			CNSquirrelAppendage.sq_RemoveAppendage(CQKf7ZW6EA9VR, "character/atswordman/5_blade/straightshot/ap_straightshot.nut");
		}
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQHNfICYy2cQUb, "character/swordman/effect/animation/atstraightshot/attack/straightshotattackfront_06.ani", 60, 0, 0), CQHNfICYy2cQUb.getVar("aniSpeedRate").getFloat(0));
		sq_CreateDrawOnlyObject(CQHNfICYy2cQUb, "character/swordman/effect/animation/atstraightshot/attack/straightshotattackbottom_00.ani", 2, true);
		CQHNfICYy2cQUb.sq_PlaySound("STRAIGHTSHOT_SLASH");
		if(CQHNfICYy2cQUb.isMyControlObject()) sq_SetMyShake(CQHNfICYy2cQUb, 20, 240);
		break;
	case 402:	
		if(CQHNfICYy2cQUb.isMyControlObject())
			sq_flashScreen(CQHNfICYy2cQUb,40, 0, 80, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	}
	return true;
}

function onProcCon_StraightShot(CQT1r9lIMV)
{
	if(!CQT1r9lIMV) return;
	local CQs27v3QexkE = CQT1r9lIMV.getSkillSubState();
	
}


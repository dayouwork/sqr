
function checkExecutableSkill_ShatteredGlass(CQuha5wUpxpPQ5)
{
	if (!CQuha5wUpxpPQ5) return false;
	local CQM4kxkRNOR = CQuha5wUpxpPQ5.sq_IsUseSkill(SKILL_SHATTEREDGLASS);
	
	if (CQM4kxkRNOR)
	{
		CQuha5wUpxpPQ5.getVar("deepDuskUse").setBool(0, false);
		CQuha5wUpxpPQ5.sq_IntVectClear();
		CQuha5wUpxpPQ5.sq_IntVectPush(0);
		CQuha5wUpxpPQ5.sq_AddSetStatePacket(STATE_SHATTEREDGLASS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ShatteredGlass(CQnZJy1Nx6Aqw)
{
	if (!CQnZJy1Nx6Aqw) return false;
	return true;
}

function onSetState_ShatteredGlass(CQpPmFuuJl, CQ3y23cYRaLfxY, CQqniT69W4m, CQKjRrJA4mMLc)
{
	if(!CQpPmFuuJl) return;
	local CQT5iSiWnp = CQpPmFuuJl.sq_GetVectorData(CQqniT69W4m, 0);
	CQpPmFuuJl.setSkillSubState(CQT5iSiWnp);
	local CQsXRMYzC28i = sq_GetSkillLevel(CQpPmFuuJl, SKILL_SHATTEREDGLASS);

	CQpPmFuuJl.sq_StopMove();
	switch(CQT5iSiWnp)
	{
	case 0:
		CQpPmFuuJl.sq_PlaySound("RG_SW_SHATTEREDGLASS_01");
		CQpPmFuuJl.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHATTEREDGLASSREADY_BODY);
		Body5Blade(CQpPmFuuJl, "SHATTEREDGLASSREADY_BODY");
		CQpPmFuuJl.getVar("extraRate").setFloat(0, 0.0);
		changQingSetAnimationATSwordman(CQpPmFuuJl, "extraRate");
		break;
	case 1:
		CQpPmFuuJl.getVar("licenseInfo").clear_vector();
		CQpPmFuuJl.getVar("licenseInfo").push_vector(CQpPmFuuJl.sq_GetBonusRateWithPassive(SKILL_SHATTEREDGLASS, STATE_SHATTEREDGLASS, 0,1.0));
		CQpPmFuuJl.sq_PlaySound("RG_SW_SHATTEREDGLASS_02");
		CQpPmFuuJl.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHATTEREDGLASSATTACK_BODY);
		Body5Blade(CQpPmFuuJl, "SHATTEREDGLASSATTACK_BODY");
		CQpPmFuuJl.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SHATTEREDGLASSATTACK);
		CQpPmFuuJl.sq_SetCurrentAttackBonusRate(CQpPmFuuJl.sq_GetBonusRateWithPassive(SKILL_SHATTEREDGLASS, STATE_SHATTEREDGLASS, 0,1.0));
		changQingSetAnimationATSwordman(CQpPmFuuJl, "extraRate");
		
		local CQ6ASjCXTnsqT9 = CQpPmFuuJl.sq_GetIntData(SKILL_SHATTEREDGLASS, 0)/100.0;
		local CQeuYwsIoDj = 500*CQ6ASjCXTnsqT9;	
		local CQXUVOql8NFfl = 120*CQ6ASjCXTnsqT9;
		sq_ClearAttackBox(sq_GetCurrentAnimation(CQpPmFuuJl));
		createAttackBox_Inhalation(CQpPmFuuJl, [-(CQeuYwsIoDj*0.45).tointeger(), -(CQXUVOql8NFfl/2).tointeger(), -4, CQeuYwsIoDj.tointeger(), CQXUVOql8NFfl.tointeger(), 163]);
		sq_AddDrawOnlyAniFromParent(CQpPmFuuJl, "character/swordman/effect/animation/atshatteredglass/shatteredglassdust_01.ani", 0, 0, 0);
		local CQxkWBg5Qv = sq_AddDrawOnlyAniFromParent(CQpPmFuuJl, "character/swordman/effect/animation/atshatteredglass/shatteredglassattack_02.ani", 0, 0, 0);
		changQingATSwordmanMyAnimationS(CQxkWBg5Qv, CQ6ASjCXTnsqT9);
		if(CQpPmFuuJl.isMyControlObject()) sq_SetMyShake(CQpPmFuuJl, 5, 150);
		break;
	}
}

function onAttack_ShatteredGlass(CQPT8RBKGAC5, CQ98ImOqc8wC38, CQtB7sljsx3, CQVFIX322OiE)
{
	if(!CQPT8RBKGAC5 || CQVFIX322OiE)	return false;
	CQPT8RBKGAC5.getVar("licenseInfo").clear_vector();
	return true;
}

function onEndState_ShatteredGlass(CQYpldFpt6feMK, CQSQLntnZlP)
{
	if(!CQYpldFpt6feMK) return;
	
	if(!FORCEUSESKILLINFO_LICENSESTATE.rawin(CQSQLntnZlP))
		CQYpldFpt6feMK.getVar("licenseInfo").clear_vector();
}

function onEndCurrentAni_ShatteredGlass(CQfzqpzRUalg1)
{
	if(!CQfzqpzRUalg1) return;
	if(!CQfzqpzRUalg1.isMyControlObject()) return;
	local CQu93L4FS4 = CQfzqpzRUalg1.getSkillSubState();
	switch(CQu93L4FS4)
	{
	case 1:
		CQfzqpzRUalg1.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQfzqpzRUalg1.sq_IntVectClear();
		CQfzqpzRUalg1.sq_IntVectPush(CQu93L4FS4 + 1);
		CQfzqpzRUalg1.sq_AddSetStatePacket(STATE_SHATTEREDGLASS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProcCon_ShatteredGlass(CQMNp8Ey7mUC)
{
	if(!CQMNp8Ey7mUC) return;
	onProcConLicense(CQMNp8Ey7mUC);
	
}


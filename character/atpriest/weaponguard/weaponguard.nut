
function checkExecutableSkill_WeaponGuard(CQUiuq5t4YQd)
{
	if (!CQUiuq5t4YQd) return false;
	if(IsOnDepravitySevenSins(CQUiuq5t4YQd)) return false;
	
	local CQHmfsHcu = CQUiuq5t4YQd.sq_IsUseSkill(SKILL_WEAPONGUARD);
	if (CQHmfsHcu)
	{
		CQUiuq5t4YQd.sq_IsEnterSkillLastKeyUnits(SKILL_WEAPONGUARD);	
		CQUiuq5t4YQd.sq_IntVectClear();
		CQUiuq5t4YQd.sq_IntVectPush(0);
		CQUiuq5t4YQd.sq_AddSetStatePacket(STATE_WEAPONGUARD, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_WeaponGuard(CQ4TuCu8)
{
	if (!CQ4TuCu8) return false;
	if(IsOnDepravitySevenSins(CQ4TuCu8)) return false;
	return true;
}

function onSetState_WeaponGuard(CQQ7ffcOTx, CQLVAn6eFIOi, CQlDcEJl9, CQIoCZiZwlJ)
{
	if(!CQQ7ffcOTx) return;
	local CQ7qr8Ra = CQQ7ffcOTx.sq_GetVectorData(CQlDcEJl9, 0);
	CQQ7ffcOTx.setSkillSubState(CQ7qr8Ra);
	local CQrl7vVqY3 = sq_GetSkillLevel(CQQ7ffcOTx, SKILL_WEAPONGUARD);
	switch(CQ7qr8Ra)
	{
	case 0:
		CQQ7ffcOTx.sq_StopMove();
		CQQ7ffcOTx.sq_SetCurrentAnimation(ANI_ATPRIEST_WEAPONGUARD_STAND_BODY);
		if(IsOnHolyFlame(CQQ7ffcOTx))
			CQQ7ffcOTx.sq_AddStateLayerAnimation(4,CQQ7ffcOTx.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/weaponguard_stand_body.ani"), 0, 0);
		
		sq_AddDrawOnlyAniFromParent(CQQ7ffcOTx, "character/priest/effect/animation/atweaponguard/weaponguard_guard.ani", 0 ,0 ,0);
		local CQC9siI4ImW4 = CNSquirrelAppendage.sq_AppendAppendage(CQQ7ffcOTx, CQQ7ffcOTx, SKILL_WEAPONGUARD, false, "character/atpriest/weaponguard/ap_weaponguard.nut", false);
		CQC9siI4ImW4.setAppendCauseSkill(BUFF_CAUSE_SKILL, ENUM_CHARACTERJOB_ATPRIEST, SKILL_WEAPONGUARD, CQrl7vVqY3);
		CNSquirrelAppendage.sq_Append(CQC9siI4ImW4, CQQ7ffcOTx, CQQ7ffcOTx, true);
		break;
	case 1:
		CQQ7ffcOTx.sq_SetCurrentAnimation(ANI_ATPRIEST_WEAPONGUARD_ATTACKED_BODY);
		if(IsOnHolyFlame(CQQ7ffcOTx))
			CQQ7ffcOTx.sq_AddStateLayerAnimation(4,CQQ7ffcOTx.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/weaponguard_attacked_body.ani"), 0, 0);
		sq_AddDrawOnlyAniFromParent(CQQ7ffcOTx, "character/priest/effect/animation/atweaponguard/weaponguard_guard.ani", 0 ,0 ,0);
		sq_AddDrawOnlyAniFromParent(CQQ7ffcOTx, "character/priest/effect/animation/atweaponguard/weaponguard_spark.ani", 0 ,0 ,0);
		sq_CreateDrawOnlyObject(CQQ7ffcOTx, "character/priest/effect/animation/atweaponguard/weaponguard_dust.ani", ENUM_DRAWLAYER_NORMAL, true);
	
		CQQ7ffcOTx.sq_SetStaticMoveInfo(0, 100, 100, true, 200, true);
		CQQ7ffcOTx.sq_SetMoveDirection(sq_GetOppositeDirection(CQQ7ffcOTx.getDirection()), ENUM_DIRECTION_NEUTRAL);
		break;
	}
}

function onEndState_WeaponGuard(CQcN6JqHh, CQAGs6gmy1E)
{
	if(!CQcN6JqHh) return;
	local CQdETxBh = CQcN6JqHh.getSkillSubState();
	
}

function onEndCurrentAni_WeaponGuard(CQywJyWMUi)
{
	if(!CQywJyWMUi) return;
	if(!CQywJyWMUi.isMyControlObject()) return;
	if(CQywJyWMUi.getSkillSubState() != 1) return;
	CQywJyWMUi.sq_IntVectClear();
	CQywJyWMUi.sq_IntVectPush(0);
	CQywJyWMUi.sq_AddSetStatePacket(STATE_WEAPONGUARD, STATE_PRIORITY_IGNORE_FORCE, true);
}

function onProcCon_WeaponGuard(CQNemGliSNcY)
{
	if(!CQNemGliSNcY) return;
	if(!CQNemGliSNcY.isDownSkillLastKey())
		CQNemGliSNcY.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

















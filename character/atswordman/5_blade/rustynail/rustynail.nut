
function checkExecutableSkill_RustyNail(CQwzhXGFwo)
{
	if (!CQwzhXGFwo) return false;
	local CQZ9GdbbHMLV = 1.0;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQwzhXGFwo, "character/atswordman/5_blade/trace/ap_trace.nut"))
		CQZ9GdbbHMLV += CNSquirrelAppendage.sq_GetAppendage(CQwzhXGFwo, "character/atswordman/5_blade/trace/ap_trace.nut").getVar("info").get_vector(1)*0.01;
	local CQzNbb9ffgmFoS = (CQwzhXGFwo.sq_GetIntData(SKILL_RUSTYNAIL, 1)*CQZ9GdbbHMLV).tointeger();
	local CQOGNpZBIuM = (CQwzhXGFwo.sq_GetIntData(SKILL_RUSTYNAIL, 2)*CQZ9GdbbHMLV).tointeger();
	local CQ8EyLEy3Btrq = (CQwzhXGFwo.sq_GetIntData(SKILL_RUSTYNAIL, 3)*CQZ9GdbbHMLV).tointeger();
	local CQWwd7ncbY = sq_FindTarget(CQwzhXGFwo, 0, CQzNbb9ffgmFoS, CQOGNpZBIuM, CQ8EyLEy3Btrq);
	if(!CQWwd7ncbY) 
	{
		CQwzhXGFwo.startCantUseSkillWarning();
		if (CQwzhXGFwo.isMessage())
			sq_AddMessage(416);
		return false;
	}
	
	local CQVxtYd8Xtsh = CQwzhXGFwo.sq_IsUseSkill(SKILL_RUSTYNAIL);
	if (CQVxtYd8Xtsh)
	{
		CQwzhXGFwo.getVar("deepDuskUse").setBool(0, false);
		local CQYd9iPPkCj6bP = CQWwd7ncbY.getZPos() + (CQWwd7ncbY.getCurrentAnimation() ? sq_GetObjectHeight(CQWwd7ncbY)/2:20);
		CQwzhXGFwo.sq_IntVectClear();
		CQwzhXGFwo.sq_IntVectPush(0);
		CQwzhXGFwo.sq_IntVectPush(sq_GetGroup(CQWwd7ncbY));
		CQwzhXGFwo.sq_IntVectPush(sq_GetUniqueId(CQWwd7ncbY));
		CQwzhXGFwo.sq_IntVectPush(CQYd9iPPkCj6bP);
		CQwzhXGFwo.sq_AddSetStatePacket(STATE_RUSTYNAIL, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_RustyNail(CQSMPHeeSzF)
{
	if (!CQSMPHeeSzF) return false;
	return true;
}

function onEndState_RustyNail(CQfHx5kl7rYFn, CQuaXz1ZqZ)
{
	if(!CQfHx5kl7rYFn) return;
	if(CQuaXz1ZqZ != STATE_RUSTYNAIL)
		CQfHx5kl7rYFn.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, true);
}

function onSetState_RustyNail(CQGrwtSaNTwrU1, CQhY5FrTxE3, CQova264aKiU, CQ2g5TJJRjfTvA)
{
	if(!CQGrwtSaNTwrU1) return;
	local CQm3arimWoP = CQGrwtSaNTwrU1.sq_GetVectorData(CQova264aKiU, 0);
	CQGrwtSaNTwrU1.setSkillSubState(CQm3arimWoP);
	local CQJLjAYhLMlNg = sq_GetSkillLevel(CQGrwtSaNTwrU1, SKILL_RUSTYNAIL);

	CQGrwtSaNTwrU1.sq_StopMove();
	CQGrwtSaNTwrU1.sq_ZStop();
	switch(CQm3arimWoP)
	{
	case 0:
		CQGrwtSaNTwrU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_RUSTYNAILREADY_BODY);	
		Body5Blade(CQGrwtSaNTwrU1, "RUSTYNAILREADY_BODY");
		CQGrwtSaNTwrU1.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, false);
		CQGrwtSaNTwrU1.getVar("rustyNailDamager").clear_vector();
		CQGrwtSaNTwrU1.getVar("rustyNailDamager").push_vector(CQGrwtSaNTwrU1.sq_GetVectorData(CQova264aKiU, 1));
		CQGrwtSaNTwrU1.getVar("rustyNailDamager").push_vector(CQGrwtSaNTwrU1.sq_GetVectorData(CQova264aKiU, 2));
		CQGrwtSaNTwrU1.getVar("pos").clear_vector();
		CQGrwtSaNTwrU1.getVar("pos").push_vector(CQGrwtSaNTwrU1.getXPos());
		CQGrwtSaNTwrU1.getVar("pos").push_vector(CQGrwtSaNTwrU1.getYPos());
		CQGrwtSaNTwrU1.getVar("pos").push_vector(CQGrwtSaNTwrU1.getZPos());
		CQGrwtSaNTwrU1.getVar("pos").push_vector(CQGrwtSaNTwrU1.sq_GetVectorData(CQova264aKiU, 3));
		CQGrwtSaNTwrU1.getVar("extraRare").setFloat(0, 0.0);
		break;
	case 1:
		CQGrwtSaNTwrU1.sq_PlaySound("RUSTYNAIL_WIRE_THROW");
		CQGrwtSaNTwrU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_RUSTYNAILSTART_BODY);
		Body5Blade(CQGrwtSaNTwrU1, "RUSTYNAILSTART_BODY");
		break;
	case 2:
		CQGrwtSaNTwrU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_RUSTYNAILDASH_BODY);
		Body5Blade(CQGrwtSaNTwrU1, "RUSTYNAILDASH_BODY");
		CQGrwtSaNTwrU1.getVar("pos").clear_vector();
		CQGrwtSaNTwrU1.getVar("pos").push_vector(CQGrwtSaNTwrU1.getXPos());
		CQGrwtSaNTwrU1.getVar("pos").push_vector(CQGrwtSaNTwrU1.getYPos());
		CQGrwtSaNTwrU1.getVar("pos").push_vector(CQGrwtSaNTwrU1.getZPos());
		break;
	case 3:
		CQGrwtSaNTwrU1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_RUSTNAILATTACK_BODY);
		Body5Blade(CQGrwtSaNTwrU1, "RUSTNAILATTACK_BODY");
		CQGrwtSaNTwrU1.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_RUSTYNAILKICK);
		CQGrwtSaNTwrU1.sq_SetCurrentAttackBonusRate(CQGrwtSaNTwrU1.sq_GetBonusRateWithPassive(SKILL_RUSTYNAIL, STATE_RUSTYNAIL, 0,1.0));
		local CQkOHM71ng = sq_AddDrawOnlyAniFromParent(CQGrwtSaNTwrU1, "character/swordman/effect/animation/atrustynail/attack/attackfront_08.ani", 0, 0, 0);
		changQingSetFloatSizeATSwordman(CQkOHM71ng, CQGrwtSaNTwrU1.getVar("aniSpeedRate").getFloat(0));
		sq_moveWithParent(CQGrwtSaNTwrU1, CQkOHM71ng);
		break;
	}
	changQingSetAnimationATSwordman(CQGrwtSaNTwrU1, "extraRare");
}

function onEndCurrentAni_RustyNail(CQatUjLiAuUI)
{
	if(!CQatUjLiAuUI) return;
	if(!CQatUjLiAuUI.isMyControlObject()) return;
	local CQ5b1QqbTBNt9P = CQatUjLiAuUI.getSkillSubState();
	switch(CQ5b1QqbTBNt9P)
	{
	case 3:
		CQatUjLiAuUI.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQatUjLiAuUI.sq_IntVectClear();
		CQatUjLiAuUI.sq_IntVectPush(CQ5b1QqbTBNt9P + 1);
		CQatUjLiAuUI.sq_AddSetStatePacket(STATE_RUSTYNAIL, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_RustyNail(CQwhiOgficW)
{
	if(!CQwhiOgficW) return;
	local CQZ4fVBSVt6Td = CQwhiOgficW.getSkillSubState();
	local CQzZuROtQC = sq_GetCurrentAnimation(CQwhiOgficW);
	local CQOPfmQcGzhM = CQwhiOgficW.sq_GetStateTimer();
	switch(CQZ4fVBSVt6Td)
	{
	case 0:
		local CQ8ySahCdsDJ6r = CQwhiOgficW.getVar("pos").get_vector(2);
		local CQWncXFOsZc = CQwhiOgficW.getVar("pos").get_vector(3);
		sq_setCurrentAxisPos(CQwhiOgficW, 2, sq_GetUniformVelocity(CQwhiOgficW.getZPos(), CQ8ySahCdsDJ6r < CQWncXFOsZc ? CQWncXFOsZc:CQ8ySahCdsDJ6r, CQOPfmQcGzhM, CQzZuROtQC.getDelaySum(0, 0)));
		break;
	case 2:
		local CQVkCdte2TZyC = sq_GetObject(CQwhiOgficW, CQwhiOgficW.getVar("rustyNailDamager").get_vector(0), CQwhiOgficW.getVar("rustyNailDamager").get_vector(1));
		CQVkCdte2TZyC = sq_GetCNRDObjectToCollisionObject(CQVkCdte2TZyC);
		if(!CQVkCdte2TZyC) break;
		local CQY6rbz7tE = CQwhiOgficW.getVar("pos").get_vector(0);
		local CQSC7p5LZ22q = CQwhiOgficW.getVar("pos").get_vector(1);
		local CQ8ySahCdsDJ6r = CQwhiOgficW.getVar("pos").get_vector(2);
		local CQni67uTSox = sq_GetDistancePos(CQVkCdte2TZyC.getXPos(), CQwhiOgficW.getDirection(), -80);
		local CQGosYc36M = CQVkCdte2TZyC.getYPos();
		local CQWncXFOsZc = CQVkCdte2TZyC.getZPos() + (CQVkCdte2TZyC.getCurrentAnimation() ? sq_GetObjectHeight(CQVkCdte2TZyC)/2:20);
		local CQplKHamBu1AZS = 100;
		local CQ38q5UgzBy = sq_GetUniformVelocity(CQY6rbz7tE, CQni67uTSox, CQOPfmQcGzhM, CQplKHamBu1AZS);
		local CQqB2zfGEc8QP = sq_GetUniformVelocity(CQSC7p5LZ22q, CQGosYc36M, CQOPfmQcGzhM, CQplKHamBu1AZS);
		if(CQwhiOgficW.isMovablePos(CQ38q5UgzBy, CQqB2zfGEc8QP))
		{
			sq_setCurrentAxisPos(CQwhiOgficW, 0, CQ38q5UgzBy);
			sq_setCurrentAxisPos(CQwhiOgficW, 1, CQqB2zfGEc8QP);
		}
		local CQKFotCift = sq_GetUniformVelocity(CQ8ySahCdsDJ6r, CQWncXFOsZc, CQOPfmQcGzhM, CQplKHamBu1AZS);
		sq_setCurrentAxisPos(CQwhiOgficW, 2, CQKFotCift);
		if(CQOPfmQcGzhM > CQplKHamBu1AZS && CQwhiOgficW.isMyControlObject())
		{
			CQwhiOgficW.sq_IntVectClear();
			CQwhiOgficW.sq_IntVectPush(3);
			CQwhiOgficW.sq_AddSetStatePacket(STATE_RUSTYNAIL, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 3:
		sq_setCurrentAxisPos(CQwhiOgficW, 2, sq_GetUniformVelocity(CQwhiOgficW.getZPos(), 0, CQOPfmQcGzhM - CQzZuROtQC.getDelaySum(0, 2), CQzZuROtQC.getDelaySum(3, 5)));
		break;
	}
}

function onKeyFrameFlag_RustyNail(CQTpgFsbrCkf, CQsQo2TN3zG3sA)
{
	if (!CQTpgFsbrCkf) return false;
	local CQ6zgT2Sbsv = sq_GetSkillLevel(CQTpgFsbrCkf, SKILL_RUSTYNAIL);
	local CQedDeDtPZVAI = CQTpgFsbrCkf.getSkillSubState();
	switch(CQedDeDtPZVAI)
	{
	case 1:
		switch(CQsQo2TN3zG3sA)
		{
		case 402:
			local CQXMvAW9kT = sq_GetObject(CQTpgFsbrCkf, CQTpgFsbrCkf.getVar("rustyNailDamager").get_vector(0), CQTpgFsbrCkf.getVar("rustyNailDamager").get_vector(1));
			CQXMvAW9kT = sq_GetCNRDObjectToCollisionObject(CQXMvAW9kT);
			if(!CQXMvAW9kT) break;
			sq_AddDrawOnlyAniFromParent(CQTpgFsbrCkf, "character/swordman/effect/animation/atrustynail/wire/cast.ani", 19, 0, 132).setCustomRotate(true, sq_ToRadian(-45.0));
			if(sq_IsHoldable(CQTpgFsbrCkf, CQXMvAW9kT))
			{
				local CQxHBMlCiE4Q = CNSquirrelAppendage.sq_AppendAppendage(CQXMvAW9kT, CQTpgFsbrCkf, SKILL_RUSTYNAIL, false, "character/atswordman/5_blade/rustynail/ap_rustynail.nut", true);
				if(CQxHBMlCiE4Q)
					sq_HoldAndDelayDie(CQXMvAW9kT, CQTpgFsbrCkf, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL, CQxHBMlCiE4Q);
			}
			break;
		case 404:
			break;
		}
		break;
	case 3:
		switch(CQsQo2TN3zG3sA)
		{
		case 401:
			CQTpgFsbrCkf.sq_PlaySound("RUSTYNAIL_KICK");
			local CQXMvAW9kT = sq_GetObject(CQTpgFsbrCkf, CQTpgFsbrCkf.getVar("rustyNailDamager").get_vector(0), CQTpgFsbrCkf.getVar("rustyNailDamager").get_vector(1));
			CQXMvAW9kT = sq_GetCNRDObjectToCollisionObject(CQXMvAW9kT);
			if(!CQXMvAW9kT) break;
			CNSquirrelAppendage.sq_RemoveAppendage(CQXMvAW9kT, "character/atswordman/5_blade/rustynail/ap_rustynail.nut");
			break;
		case 402:
			if(!CQTpgFsbrCkf.isMyControlObject()) break;
			sq_SetMyShake(CQTpgFsbrCkf, 5, 50);	
			break;
		case 406:
			CQTpgFsbrCkf.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_RUSTYNAILSLASH);
			CQTpgFsbrCkf.sq_SetCurrentAttackBonusRate(CQTpgFsbrCkf.sq_GetBonusRateWithPassive(SKILL_RUSTYNAIL, STATE_RUSTYNAIL, 1,1.0));
			break;
		case 407:
			sq_AddDrawOnlyAniFromParent(CQTpgFsbrCkf, "character/swordman/effect/animation/atrustynail/attack/attackfloor_00.ani", 0, 0, 0);
			if(!CQTpgFsbrCkf.isMyControlObject()) break;
			sq_SetMyShake(CQTpgFsbrCkf, 5, 200);
			break;
		case 408:
			
			break;
		}
		break;
	}
	return true;
}

function onProcCon_RustyNail(CQ9e8Qozqjf)
{
	if(!CQ9e8Qozqjf) return;
	
}


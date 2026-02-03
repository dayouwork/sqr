
function checkExecutableSkill_ShakerBlast(CQQGi69y5oy)
{
	if (!CQQGi69y5oy) return false;
	if(CQQGi69y5oy.sq_GetIntData(SKILL_SHAKERBLAST, 9) < 1 && CQQGi69y5oy.getState() == 6)
		return false;
	
	local CQLERxZYiM9fA = CQQGi69y5oy.sq_IsUseSkill(SKILL_SHAKERBLAST);
	if (CQLERxZYiM9fA)
	{
		CQQGi69y5oy.getVar("deepDuskUse").setBool(0, false);
		CQQGi69y5oy.sq_IntVectClear();
		CQQGi69y5oy.sq_IntVectPush((CQQGi69y5oy.sq_GetIntData(SKILL_SHAKERBLAST, 9) > 0 && CQQGi69y5oy.getState() == 6) ? 3:0);
		CQQGi69y5oy.sq_AddSetStatePacket(STATE_SHAKERBLAST, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ShakerBlast(CQlwiyaVVv)
{
	if (!CQlwiyaVVv) return false;
	if(CQlwiyaVVv.sq_GetIntData(SKILL_SHAKERBLAST, 9) < 1 && CQlwiyaVVv.getState() == 6)
		return false;
	return true;
}

function onSetState_ShakerBlast(CQIxfFUPTykL, CQ7dS3frFBGAsc, CQhIEcKxvkzQ1, CQDlF6NZvhwC)
{
	if(!CQIxfFUPTykL) return;
	local CQcsrSks1X = CQIxfFUPTykL.sq_GetVectorData(CQhIEcKxvkzQ1, 0);
	CQIxfFUPTykL.setSkillSubState(CQcsrSks1X);
	local CQAr711lYz4f = sq_GetSkillLevel(CQIxfFUPTykL, SKILL_SHAKERBLAST);

	CQIxfFUPTykL.sq_StopMove();
	CQIxfFUPTykL.sq_ZStop();
	switch(CQcsrSks1X)
	{
	case 0:
		CQIxfFUPTykL.sq_PlaySound("SHAKER_BLAST_SWIRL");
		CQIxfFUPTykL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHAKERBLAST_READY_BODY);
		Body5Blade(CQIxfFUPTykL, "SHAKERBLAST_READY_BODY");
		CQIxfFUPTykL.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, false);
		CQIxfFUPTykL.getVar("extraRate").setFloat(0, 0.0);
		changQingSetAnimationATSwordman(CQIxfFUPTykL, "extraRate");
		break;
	case 1:
		CQIxfFUPTykL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHAKERBLAST_ATTACK1_BODY);	
		Body5Blade(CQIxfFUPTykL, "SHAKERBLAST_ATTACK1_BODY");
		changQingSetAnimationATSwordman(CQIxfFUPTykL, "extraRate");
		CQIxfFUPTykL.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SHAKERBLASTTURNATTACK);		
		CQIxfFUPTykL.sq_SetCurrentAttackBonusRate(CQIxfFUPTykL.sq_GetBonusRateWithPassive(SKILL_SHAKERBLAST, STATE_SHAKERBLAST, 0,1.0));
		local CQdYIjS4Iso2qz = CQIxfFUPTykL.sq_GetIntData(SKILL_SHAKERBLAST, 6)/100.0;
		CQIxfFUPTykL.getVar("licenseInfo").clear_vector();
		CQIxfFUPTykL.getVar("licenseInfo").push_vector(CQIxfFUPTykL.sq_GetBonusRateWithPassive(SKILL_SHAKERBLAST, STATE_SHAKERBLAST, 0,1.0)*CQIxfFUPTykL.sq_GetIntData(SKILL_SHAKERBLAST, 3));
		local CQyv7wrJh4R = [
			"Effect/Animation/ATShakerBlast/Attack1/Attack1_Back_00.ani",
			"Effect/Animation/ATShakerBlast/Attack1/Attack1Smoke_Back_00.ani",
			"Effect/Animation/ATShakerBlast/Attack1/Attack1_Front_00.ani",
			"Effect/Animation/ATShakerBlast/Attack1/Attack1Smoke_Front_00.ani"
		];
		foreach(index, path in CQyv7wrJh4R)
		{
			local CQNgIP6qykAAQ = sq_AddDrawOnlyAniFromParent(CQIxfFUPTykL, "character/swordman/" + path, 0, -1 + (index/2)*2, 0);
			changQingSetFloatSizeATSwordman(CQNgIP6qykAAQ, CQIxfFUPTykL.getVar("aniSpeedRate").getFloat(0));
			changQingATSwordmanMyAnimationS(CQNgIP6qykAAQ, CQdYIjS4Iso2qz);
			sq_moveWithParent(CQIxfFUPTykL, CQNgIP6qykAAQ);
		}
		
		CQIxfFUPTykL.getVar("pos").clear_vector();
		CQIxfFUPTykL.getVar("pos").push_vector(CQIxfFUPTykL.getXPos());
		CQIxfFUPTykL.getVar("pos").push_vector(sq_GetDistancePos(CQIxfFUPTykL.getXPos(), CQIxfFUPTykL.getDirection(), CQIxfFUPTykL.sq_GetIntData(SKILL_SHAKERBLAST, 0) + (CQIxfFUPTykL.sq_GetInputDirection(0) == CQIxfFUPTykL.getDirection() ? CQIxfFUPTykL.sq_GetIntData(SKILL_SHAKERBLAST, 0):0)));
		CQIxfFUPTykL.getVar("pos").push_vector(CQIxfFUPTykL.sq_GetIntData(SKILL_SHAKERBLAST, 1));
		local CQb3TBKh6E = CQIxfFUPTykL.sq_GetIntData(SKILL_SHAKERBLAST, 3);
		CQIxfFUPTykL.setTimeEvent(0, sq_GetCurrentAnimation(CQIxfFUPTykL).getDelaySum(0, 6)/CQb3TBKh6E, CQb3TBKh6E, true);
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQIxfFUPTykL), CQdYIjS4Iso2qz, CQdYIjS4Iso2qz, CQdYIjS4Iso2qz);
		if(CQIxfFUPTykL.isMyControlObject()) sq_SetMyShake(CQIxfFUPTykL, 3, 200);
		break;
	case 2:
		CQIxfFUPTykL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHAKERBLAST_ATTACK1ENDBODY_BODY);
		Body5Blade(CQIxfFUPTykL, "SHAKERBLAST_ATTACK1ENDBODY_BODY");
		changQingSetAnimationATSwordman(CQIxfFUPTykL, "extraRate");
		break;
	case 3:
		CQIxfFUPTykL.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, true);
		CQIxfFUPTykL.sq_PlaySound("SHAKER_BLAST_SLASH");
		CQIxfFUPTykL.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHAKERBLAST_ATTACK2_BODY);	
		Body5Blade(CQIxfFUPTykL, "SHAKERBLAST_ATTACK2_BODY");
		changQingSetAnimationATSwordman(CQIxfFUPTykL, "extraRate");
		if(!CQIxfFUPTykL.isMyControlObject()) break;
		sq_SetMyShake(CQIxfFUPTykL, 5, 170);
		sq_flashScreen(CQIxfFUPTykL,0, 100, 150, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	}
}

function onTimeEvent_ShakerBlast(CQFLKgoHm2KQ, CQ2OqmvoDnmxn7, CQmt3s8bliMfc)
{
	if(!CQFLKgoHm2KQ) return false;
	CQFLKgoHm2KQ.resetHitObjectList();
	return false;
}

function onAttack_ShakerBlast(CQJbpCLMpM, CQkhgdqDNv75, CQa4ongteAsCTt, CQ5ZgEBdJVj)
{
	if(!CQJbpCLMpM || CQ5ZgEBdJVj)	return false;
	CQJbpCLMpM.getVar("licenseInfo").set_vector(1, 0);
	if(CQJbpCLMpM.getSkillSubState() == 1)
	{
		if(sq_IsHoldable(CQJbpCLMpM,CQkhgdqDNv75) && !sq_IsFixture(CQkhgdqDNv75))
		{
			local CQwPFLOVvcFEl = CNSquirrelAppendage.sq_AppendAppendage(CQkhgdqDNv75, CQJbpCLMpM, SKILL_SHAKERBLAST, false, "character/atswordman/5_blade/shakerblast/ap_shakerblast.nut", true);
			if(CQwPFLOVvcFEl)
			{
				sq_MoveToAppendageForce(CQkhgdqDNv75, CQJbpCLMpM, CQJbpCLMpM, 0, 0, CQkhgdqDNv75.getZPos()-CQJbpCLMpM.getZPos(), 400, true, CQwPFLOVvcFEl,true);
				CQwPFLOVvcFEl.getAppendageInfo().setValidTime(300);
			}
		}
	}
	return true;
}

function onEndCurrentAni_ShakerBlast(CQZyv8QPOO)
{
	if(!CQZyv8QPOO) return;
	if(!CQZyv8QPOO.isMyControlObject()) return;
	local CQzUBvjx4XXY = CQZyv8QPOO.getSkillSubState();
	switch(CQzUBvjx4XXY)
	{
	case 3:
		CQZyv8QPOO.sq_IntVectClear();
		CQZyv8QPOO.sq_IntVectPush(1);
		CQZyv8QPOO.sq_IntVectPush(0);
		CQZyv8QPOO.sq_IntVectPush(0);
		CQZyv8QPOO.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 2:
		if(CQZyv8QPOO.sq_GetIntData(SKILL_SHAKERBLAST, 8) > 0)
		{
			CQZyv8QPOO.sq_IntVectClear();
			CQZyv8QPOO.sq_IntVectPush(1);
			CQZyv8QPOO.sq_IntVectPush(0);
			CQZyv8QPOO.sq_IntVectPush(0);
			CQZyv8QPOO.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
		{
			CQZyv8QPOO.sq_IntVectClear();
			CQZyv8QPOO.sq_IntVectPush(CQzUBvjx4XXY + 1);
			CQZyv8QPOO.sq_AddSetStatePacket(STATE_SHAKERBLAST, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	default:
		CQZyv8QPOO.sq_IntVectClear();
		CQZyv8QPOO.sq_IntVectPush(CQzUBvjx4XXY + 1);
		CQZyv8QPOO.sq_AddSetStatePacket(STATE_SHAKERBLAST, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_ShakerBlast(CQIktiG7uzwhhc)
{
	if(!CQIktiG7uzwhhc) return;
	local CQ769JyZCs = CQIktiG7uzwhhc.getSkillSubState();
	switch(CQ769JyZCs)
	{
	case 1:
		local CQrCt5xwT4iC = CQIktiG7uzwhhc.getVar("pos").get_vector(0);
		local CQCS8x5TDkdFd6 = CQIktiG7uzwhhc.getVar("pos").get_vector(1);
		local CQcDOyH48EP = sq_GetCurrentAnimation(CQIktiG7uzwhhc);
		local CQAozFuEQ2leM = CQcDOyH48EP.getDelaySum(0, 6);
		local CQdqZ3dmMn = CQIktiG7uzwhhc.sq_GetStateTimer();
		local CQylwlX3cinh = sq_GetUniformVelocity(CQrCt5xwT4iC, CQCS8x5TDkdFd6, CQdqZ3dmMn, CQAozFuEQ2leM);
		if(CQIktiG7uzwhhc.isMovablePos(CQylwlX3cinh, CQIktiG7uzwhhc.getYPos()))
			sq_setCurrentAxisPos(CQIktiG7uzwhhc, 0, CQylwlX3cinh);
		local CQN84raGKMB5C5 = sq_GetUniformVelocity(0, CQIktiG7uzwhhc.getVar("pos").get_vector(2), CQdqZ3dmMn, CQAozFuEQ2leM);
		sq_setCurrentAxisPos(CQIktiG7uzwhhc, 2, CQN84raGKMB5C5);
		break;
	}
}

function onKeyFrameFlag_ShakerBlast(CQbBESmigvW, CQFF4MRgtA6NV)
{
	if (!CQbBESmigvW) return false;
	local CQ2pEjVM5VEH = sq_GetSkillLevel(CQbBESmigvW, SKILL_SHAKERBLAST);
	local CQmQjwrSUcgIDc = CQbBESmigvW.getSkillSubState();
	switch(CQFF4MRgtA6NV)
	{
	case 401:
		if(CQbBESmigvW.isMyControlObject())
		{
			CQbBESmigvW.sq_StartWrite();
			CQbBESmigvW.sq_WriteDword(SKILL_SHAKERBLAST);
			CQbBESmigvW.sq_WriteDword(CQbBESmigvW.sq_GetBonusRateWithPassive(SKILL_SHAKERBLAST, STATE_SHAKERBLAST, 1,1.0));	
			CQbBESmigvW.sq_WriteDword(CQbBESmigvW.sq_GetIntData(SKILL_SHAKERBLAST, 7));										
			CQbBESmigvW.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		break;
	}
	return true;
}

function onProcCon_ShakerBlast(CQJxGOTvSOD)
{
	if(!CQJxGOTvSOD) return;
	local CQkdnB2dl6cnF = CQJxGOTvSOD.getSkillSubState();
	onProcConLicense(CQJxGOTvSOD);
	
}



function ChangQingATSwordmanFun1ShakerBlast(CQaMMgDCol, CQ5HumWW9sq8)
{
	local CQwadslxw42NAz = sq_GetCustomAttackInfo(CQaMMgDCol, 196);
	sq_SetCurrentAttackBonusRate(CQwadslxw42NAz, CQ5HumWW9sq8.readDword());
	sq_SetCurrentAttackInfo(CQaMMgDCol, CQwadslxw42NAz);
	
	setCurrentAnimationFromCutomIndex(CQaMMgDCol, 371);
	local CQZeyCK6Hmu = CQ5HumWW9sq8.readDword()*0.01;
	changQingATSwordmanMyAnimationS(CQaMMgDCol, CQZeyCK6Hmu);
	changQingATSwordmanMyAnimationS(sq_AddDrawOnlyAniFromParent(CQaMMgDCol, "passiveobject/changqing_751675335_new/atswordman/animation/atshakerblast/attack2_back_00.ani", 0, -1, 0), CQZeyCK6Hmu);
}


function ChangQingATSwordmanFun3ShakerBlast(CQzcddpIYp9IS)
{
	if(CQzcddpIYp9IS.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQzcddpIYp9IS);
}

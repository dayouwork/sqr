
function checkExecutableSkill_DevilSlash(CQNpnCCjL1AG5m)
{
	if (!CQNpnCCjL1AG5m) return false;
	local CQ7DWxBmZ3Zw = CQNpnCCjL1AG5m.sq_IsUseSkill(SKILL_DEVILSLASH);
	local CQro7yOhUmq = CQNpnCCjL1AG5m.getState();
	if (CQ7DWxBmZ3Zw)
	{
		if(sq_GetIntData(CQNpnCCjL1AG5m, SKILL_DEVILSLASH, 16) != 0)	
		{
			CQNpnCCjL1AG5m.sq_IntVectClear();
			CQNpnCCjL1AG5m.sq_IntVectPush(10);
			CQNpnCCjL1AG5m.sq_AddSetStatePacket(STATE_DEVILSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
			return true;
		}
		if(sq_GetSkillLevel(CQNpnCCjL1AG5m, SKILL_BLADEMASTERY) > 0 && CQNpnCCjL1AG5m.getWeaponSubType() == 1 && CQro7yOhUmq > 14 && CQro7yOhUmq != STATE_WEAPONCOMBO)
		{
			CQNpnCCjL1AG5m.sq_IntVectClear();
			CQNpnCCjL1AG5m.sq_IntVectPush(2);
			CQNpnCCjL1AG5m.sq_IntVectPush(1);
			CQNpnCCjL1AG5m.sq_IntVectPush(1);
			CQNpnCCjL1AG5m.sq_AddSetStatePacket(STATE_DEVILSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
		{
			CQNpnCCjL1AG5m.sq_IsEnterSkillLastKeyUnits(SKILL_DEVILSLASH);
			CQNpnCCjL1AG5m.sq_IntVectClear();
			CQNpnCCjL1AG5m.sq_IntVectPush(0);
			CQNpnCCjL1AG5m.sq_AddSetStatePacket(STATE_DEVILSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		return true;
	}
	return false;
}

function checkCommandEnable_DevilSlash(CQAqIGQ1Sp1Rv)
{
	if (!CQAqIGQ1Sp1Rv) return false;
	return true;
}

function onSetState_DevilSlash(CQdll33i71y3, CQy8LlGbpn9XbD, CQNBQryfNDI, CQbF3SxDxNkon)
{
	if(!CQdll33i71y3) return;
	local CQFpq15tJY = CQdll33i71y3.sq_GetVectorData(CQNBQryfNDI, 0);
	CQdll33i71y3.setSkillSubState(CQFpq15tJY);
	local CQgQ3jHcRAbc = sq_GetSkillLevel(CQdll33i71y3, SKILL_DEVILSLASH);
	local CQozpwnVO8Vvdy = getIndexChangQingSword(CQdll33i71y3);
	
	CQdll33i71y3.sq_StopMove();
	switch(CQFpq15tJY)
	{
	case 0:
		CQdll33i71y3.sq_PlaySound("SW_DEVILSLASH");
		CQdll33i71y3.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DEVILSLASHCHARGE1);
		ChangQingMagicSword(CQdll33i71y3, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_DEVILSLASHCHARGE1]);
		local CQ29hPdO4xe = sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 14);	
		CQdll33i71y3.getVar("speedAdd").setFloat(0, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 15)*0.01 - 1.0);
		local CQmMFBXxbI46f = 560.0 / CQ29hPdO4xe.tofloat();
		CQdll33i71y3.sq_SetStaticSpeedInfo(2, 2, 1000, 1000, CQmMFBXxbI46f, CQmMFBXxbI46f);
		
		local CQJHbga7X6 = [
			["fire/chargewinglight_1.ani", "fire/chargewing_1.ani", "fire/chargehand_1.ani", "fire/chargehandcircle_1.ani" ],
			["ice/chargewinglight_1.ani", "ice/chargewing_1.ani", "ice/chargehand_1.ani", "ice/chargehandcircle_1.ani" ],
			["dark/chargewinglight_1.ani", "dark/chargewing_1.ani", "dark/chargehand_1.ani", "dark/chargehandcircle_1.ani" ],
			["light/chargewinglight_1.ani", "light/chargewing_1.ani", "light/chargehand_1.ani", "light/chargehandcircle_1.ani" ],
			["nothing/chargewinglight_1.ani", "nothing/chargewing_1.ani", "nothing/chargehand_1.ani", "nothing/chargehandcircle_1.ani" ]
		];
		foreach(index, name in CQJHbga7X6[CQozpwnVO8Vvdy])
			CQdll33i71y3.sq_AddStateLayerAnimation(-1 + 1001*index, CQdll33i71y3.sq_CreateCNRDAnimation("effect/animation/atdevilslash/" + name), 0, 0);
		break;
	case 1:	
		CQdll33i71y3.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DEVILSLASHCHARGE2);
		ChangQingMagicSword(CQdll33i71y3, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_DEVILSLASHCHARGE2]);
		
		local CQJHbga7X6 = [
			["fire/chargewinglight_2.ani", "fire/chargewing_2.ani", "fire/chargehand_2.ani", "fire/chargehandcircle_2.ani", "fire/chargehandcircle2_2.ani" ],
			["ice/chargewinglight_2.ani", "ice/chargewing_2.ani", "ice/chargehand_2.ani", "ice/chargehandcircle_2.ani", "ice/chargehandcircle2_2.ani" ],
			["dark/chargewinglight_2.ani", "dark/chargewing_2.ani", "dark/chargehand_2.ani", "dark/chargehandcircle_2.ani", "dark/chargehandcircle2_2.ani" ],
			["light/chargewinglight_2.ani", "light/chargewing_2.ani", "light/chargehand_2.ani", "light/chargehandcircle_2.ani", "light/chargehandcircle2_2.ani" ],
			["nothing/chargewinglight_2.ani", "nothing/chargewing_2.ani", "nothing/chargehand_2.ani", "nothing/chargehandcircle_2.ani", "nothing/chargehandcircle2_2.ani" ]
		];
		foreach(index, name in CQJHbga7X6[CQozpwnVO8Vvdy])
			CQdll33i71y3.sq_AddStateLayerAnimation(-1 + 1001*index, CQdll33i71y3.sq_CreateCNRDAnimation("effect/animation/atdevilslash/" + name), 0, 0);
		break;
	case 2:	
		CQdll33i71y3.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DEVILSLASHDASH);
		ChangQingMagicSword(CQdll33i71y3, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_DEVILSLASHDASH]);
		changQingSetAnimationATSwordman(CQdll33i71y3, "speedAdd");
		
		local CQasysRwiaAa7t = CQdll33i71y3.sq_GetVectorData(CQNBQryfNDI, 1);
		local CQ29hPdO4xe = sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 0);
		local CQwYtcr3QmKb8 = sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 1);
		local CQZR9uTEMG = sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 2);
		if(CQdll33i71y3.sq_GetVectorData(CQNBQryfNDI, 2) == 1)
			CQasysRwiaAa7t = sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 2);
		
		local CQz2PH2mc1M6 = sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 10);	
		local CQOKx4DhsbtB4r = sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 4);	
		local CQ8IZzWGgD7 = CQdll33i71y3.sq_GetBonusRateWithPassive(SKILL_DEVILSLASH, STATE_DEVILSLASH, 0, 1.0);
		local CQWWwtlitNsaZ = CQdll33i71y3.sq_GetBonusRateWithPassive(SKILL_DEVILSLASH, STATE_DEVILSLASH, 1, 1.0);
		local CQSv5DKbZYjW = CQdll33i71y3.sq_GetBonusRateWithPassive(SKILL_DEVILSLASH, STATE_DEVILSLASH, 2, 1.0);
		local CQfgw2pNnPFbXF = CQ8IZzWGgD7;
		local CQu35TbSA8Y = CQdll33i71y3.sq_GetBonusRateWithPassive(SKILL_DEVILSLASH, STATE_DEVILSLASH, 3, 1.0);
		local CQMZEe9t6xXlS = CQdll33i71y3.sq_GetBonusRateWithPassive(SKILL_DEVILSLASH, STATE_DEVILSLASH, 4, 1.0);
		local CQnPjAZ9oI = CQdll33i71y3.sq_GetBonusRateWithPassive(SKILL_DEVILSLASH, STATE_DEVILSLASH, 5, 1.0);
		local CQGyHNECB53M = CQu35TbSA8Y;
		if(CQasysRwiaAa7t < CQ29hPdO4xe)		
		{
			CQOKx4DhsbtB4r = sq_GetShuttleValue(CQOKx4DhsbtB4r, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 5), CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 0));
			
		}
		else if(CQasysRwiaAa7t < CQwYtcr3QmKb8)	
		{
			CQOKx4DhsbtB4r = sq_GetShuttleValue(sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 6), sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 7), CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 1));
			CQfgw2pNnPFbXF = sq_GetShuttleValue(CQ8IZzWGgD7, CQWWwtlitNsaZ, CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 1));
			CQGyHNECB53M = sq_GetShuttleValue(CQu35TbSA8Y, CQMZEe9t6xXlS, CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 1));
		}
		else					
		{
			CQOKx4DhsbtB4r = sq_GetShuttleValue(sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 8), sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 9), CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 2));
			CQfgw2pNnPFbXF = sq_GetShuttleValue(CQWWwtlitNsaZ, CQSv5DKbZYjW, CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 2));
			CQGyHNECB53M = sq_GetShuttleValue(CQMZEe9t6xXlS, CQnPjAZ9oI, CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 2));
			
			if(sq_GetSkillLevel(CQdll33i71y3, SKILL_HEAVYSWORDMASTERY) > 0 && CQdll33i71y3.getWeaponSubType() == 3)	
			{
				CQz2PH2mc1M6 += sq_GetShuttleValue(0, sq_GetLevelData(CQdll33i71y3, SKILL_HEAVYSWORDMASTERY, 13, sq_GetSkillLevel(CQdll33i71y3, SKILL_HEAVYSWORDMASTERY)), CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 2));
				CQfgw2pNnPFbXF += CQfgw2pNnPFbXF*0.01*sq_GetShuttleValue(0, sq_GetLevelData(CQdll33i71y3, SKILL_HEAVYSWORDMASTERY, 2, sq_GetSkillLevel(CQdll33i71y3, SKILL_HEAVYSWORDMASTERY)), CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 2));
				CQGyHNECB53M += CQGyHNECB53M*0.01*sq_GetShuttleValue(0, sq_GetLevelData(CQdll33i71y3, SKILL_HEAVYSWORDMASTERY, 3, sq_GetSkillLevel(CQdll33i71y3, SKILL_HEAVYSWORDMASTERY)), CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 2));
				addHeavyswordmasteryBuff(CQdll33i71y3);	
			}
		}
		
		local CQhnUhhWwQiJIu = sq_GetShuttleValue(150, 300, CQasysRwiaAa7t, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 2));
		CQdll33i71y3.getVar("pos").clear_vector();
		CQdll33i71y3.getVar("pos").push_vector(CQdll33i71y3.getXPos());
		CQdll33i71y3.getVar("pos").push_vector(sq_GetDistancePos(CQdll33i71y3.getXPos(), CQdll33i71y3.getDirection(), CQdll33i71y3.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQdll33i71y3.getDirection()) ? 0:CQhnUhhWwQiJIu));
		
		CQdll33i71y3.getVar("DevilSlashInfo").setInt(0, CQasysRwiaAa7t);										
		CQdll33i71y3.getVar("DevilSlashInfo").setInt(1, CQOKx4DhsbtB4r);									
		CQdll33i71y3.getVar("DevilSlashInfo").setInt(2, CQfgw2pNnPFbXF.tointeger());							
		CQdll33i71y3.getVar("DevilSlashInfo").setInt(3, CQGyHNECB53M.tointeger());							
		CQdll33i71y3.getVar("DevilSlashInfo").setInt(4, CQz2PH2mc1M6);									
		CQdll33i71y3.getVar("DevilSlashInfo").setInt(5, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 3));	
		
		local CQJHbga7X6 = [
			["fire/dash_light.ani", "fire/dash_wing.ani" ],
			["ice/dash_light.ani", "ice/dash_wing.ani" ],
			["dark/dash_light.ani", "dark/dash_wing.ani" ],
			["light/dash_light.ani", "light/dash_wing.ani" ],
			["nothing/dash_light.ani", "nothing/dash_wing.ani" ]
		];
		CQdll33i71y3.sq_AddStateLayerAnimation(-1 + 1001*CQozpwnVO8Vvdy, CQdll33i71y3.sq_CreateCNRDAnimation("effect/animation/atdevilslash/" + CQJHbga7X6[CQozpwnVO8Vvdy][0]), 0, 0);
		
		sq_CreateDrawOnlyObject(CQdll33i71y3, "character/swordman/effect/animation/atdevilslash/dark/dash_dust.ani", ENUM_DRAWLAYER_NORMAL, true);
		sq_CreateDrawOnlyObject(CQdll33i71y3, "character/swordman/effect/animation/atdevilslash/" + CQJHbga7X6[CQozpwnVO8Vvdy][1], ENUM_DRAWLAYER_NORMAL, true);
		break;
	case 3:	
		local CQasysRwiaAa7t = CQdll33i71y3.getVar("DevilSlashInfo").getInt(0);	
		CQdll33i71y3.sq_PlaySound("SW_DEVILSLASH_FIN");
		CQdll33i71y3.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DEVILSLASHMULTIATTACK);
		ChangQingMagicSword(CQdll33i71y3, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_DEVILSLASHMULTIATTACK]);
		changQingSetAnimationATSwordman(CQdll33i71y3, "speedAdd");	
		
		local CQz2PH2mc1M6 = CQdll33i71y3.getVar("DevilSlashInfo").getInt(4);	
		local CQKCuRjw3GJl = CQz2PH2mc1M6/100.0;
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQdll33i71y3), CQKCuRjw3GJl, CQKCuRjw3GJl, CQKCuRjw3GJl);
		
		CQdll33i71y3.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DEVILSLASH1);
		CQdll33i71y3.sq_SetCurrentAttackBonusRate(CQdll33i71y3.getVar("DevilSlashInfo").getInt(2));
		break;
	case 4:
		local CQasysRwiaAa7t = CQdll33i71y3.getVar("DevilSlashInfo").getInt(0);	
		local CQ29hPdO4xe = sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 0);
		local CQwYtcr3QmKb8 = sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 1);
		local CQZR9uTEMG = sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 2);
		
		CQdll33i71y3.sq_SetCurrentAnimation(CQasysRwiaAa7t < CQZR9uTEMG ? ATSWORDMAN_ANI_DEVILSLASH2DEGREE:ATSWORDMAN_ANI_DEVILSLASH3DEGREE);
		ChangQingMagicSword(CQdll33i71y3, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[CQasysRwiaAa7t < CQZR9uTEMG ? ATSWORDMAN_ANI_DEVILSLASH2DEGREE:ATSWORDMAN_ANI_DEVILSLASH3DEGREE]);
		CQdll33i71y3.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		
		local CQmMFBXxbI46f = CQdll33i71y3.getVar("aniSpeedRate").getFloat(0);
		if(CQasysRwiaAa7t < CQZR9uTEMG)
		{
			CQdll33i71y3.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DEVILSLASH2);
			CQdll33i71y3.sq_SetCurrentAttackBonusRate(CQdll33i71y3.getVar("DevilSlashInfo").getInt(3));
		}
		else
		{
			local CQxVCoiGqPgmUY = sq_AddDrawOnlyAniFromParent(CQdll33i71y3, "character/swordman/effect/animation/atdevilslash/napdo_addeffect.ani", 0 ,0 ,0);
			changQingSetFloatSizeATSwordman(CQxVCoiGqPgmUY, CQmMFBXxbI46f);
			if(CQdll33i71y3.isMyControlObject())
				sq_flashScreen(CQdll33i71y3, 300, (CQdll33i71y3.sq_GetDelaySum()*0.75).tointeger(), 150, 180, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		}
		break;
	case 10:	
		CQdll33i71y3.getVar("speedAdd").setFloat(0, sq_GetIntData(CQdll33i71y3, SKILL_DEVILSLASH, 15)*0.01 - 1.0);
		CQdll33i71y3.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DEVILSLASHATTACK_BODY);
		ChangQingMagicSword(CQdll33i71y3, "DEVILSLASHATTACK_BODY");
		changQingSetAnimationATSwordman(CQdll33i71y3, "speedAdd");	
		CQdll33i71y3.setShowEquipmentLayer(10,false);
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQdll33i71y3, "character/swordman/effect/animation/atdevilslash/110lvequipment/attackbodyeffect_00.ani", 0 ,0 ,0), CQdll33i71y3.getVar("aniSpeedRate").getFloat(0));
		
		CQdll33i71y3.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DEVILSLASH2);
		CQdll33i71y3.sq_SetCurrentAttackBonusRate(CQdll33i71y3.sq_GetBonusRateWithPassive(SKILL_DEVILSLASH, STATE_DEVILSLASH, 5, 3.0));
		if(!CQdll33i71y3.isMyControlObject()) break;
		sq_flashScreen(CQdll33i71y3,240, 180, 0, 178, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQdll33i71y3, 10, 200);
		break;
	}
}

function onEndCurrentAni_DevilSlash(CQmxGXzFR3IdC)
{
	if(!CQmxGXzFR3IdC) return;
	if(!CQmxGXzFR3IdC.isMyControlObject()) return;
	local CQM6VaURg14F = CQmxGXzFR3IdC.getSkillSubState();
	switch(CQM6VaURg14F)
	{
	case 4:
	case 10:
		CQmxGXzFR3IdC.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 0:
		CQmxGXzFR3IdC.sq_IntVectClear();
		CQmxGXzFR3IdC.sq_IntVectPush(1);
		CQmxGXzFR3IdC.sq_IntVectPush(CQmxGXzFR3IdC.sq_GetStateTimer());	
		CQmxGXzFR3IdC.sq_AddSetStatePacket(STATE_DEVILSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQmxGXzFR3IdC.sq_IntVectClear();
		CQmxGXzFR3IdC.sq_IntVectPush(CQM6VaURg14F + 1);
		CQmxGXzFR3IdC.sq_AddSetStatePacket(STATE_DEVILSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_DevilSlash(CQYQscsNaIZRY6)
{
	if(!CQYQscsNaIZRY6) return;
	local CQSzTumuR5q3q = CQYQscsNaIZRY6.getSkillSubState();
	switch(CQSzTumuR5q3q)
	{
	case 2:
		local CQf9KHgYWQ = CQYQscsNaIZRY6.getVar("pos").get_vector(0);
		local CQuNm4B9LauS = CQYQscsNaIZRY6.getVar("pos").get_vector(1);
		local CQMG2zOAn39obt = sq_GetCurrentAnimation(CQYQscsNaIZRY6);
		local CQnEmWlrPUI = CQMG2zOAn39obt.getDelaySum(false);
		local CQGw2D3zkGkch = CQYQscsNaIZRY6.sq_GetStateTimer();
		local CQhxo2FXi1 = sq_GetUniformVelocity(CQf9KHgYWQ, CQuNm4B9LauS, CQGw2D3zkGkch, CQnEmWlrPUI);
		if(CQYQscsNaIZRY6.isMovablePos(CQhxo2FXi1, CQYQscsNaIZRY6.getYPos()))
			sq_setCurrentAxisPos(CQYQscsNaIZRY6, 0, CQhxo2FXi1);
		break;
	}
}

function onAttack_DevilSlash(CQpdRktsVbb3, CQ3fDezQQSVXfc, CQq1vA45Gde, CQKJBNpKdY5oR)
{
	if(!CQpdRktsVbb3 || CQKJBNpKdY5oR)	return false;
	if(!CQ3fDezQQSVXfc.isObjectType(17)) 	return false;
	local CQTsthnpsP = CQpdRktsVbb3.getSkillSubState();
	if(CQTsthnpsP == 10)
	{
		local CQsWVqdj27Rc = CNSquirrelAppendage.sq_AppendAppendage(CQ3fDezQQSVXfc, CQpdRktsVbb3, SKILL_DEVILSLASH, false, "character/atswordman/1_swordmaster/devilslash/ap_devilslash.nut", true);
		if(CQsWVqdj27Rc)
		{
			CQsWVqdj27Rc.getAppendageInfo().setValidTime(2000);
			destroyObjectByVar(CQsWVqdj27Rc, "Pool");
			local CQ6vWIX2teAR8x = sq_AddDrawOnlyAniFromParent(CQ3fDezQQSVXfc, "character/swordman/effect/animation/atdevilslash/110lvequipment/line_00.ani", 0, 0, CQ3fDezQQSVXfc.getCurrentAnimation() ? sq_GetObjectHeight(CQ3fDezQQSVXfc)/2:20);
			CQ6vWIX2teAR8x.getCurrentAnimation().setSpeedRate(900.0/2000.0*100.0);
			sq_moveWithParent(CQ3fDezQQSVXfc, CQ6vWIX2teAR8x);
			CQsWVqdj27Rc.getVar("Pool").push_obj_vector(CQ6vWIX2teAR8x);
		}
	}

	return true;
}

function onKeyFrameFlag_DevilSlash(CQeg8VaFZIz, CQX3OfUnj5L6B)
{
	if (!CQeg8VaFZIz) return false;
	local CQxLlUMRAq = sq_GetSkillLevel(CQeg8VaFZIz, SKILL_DEVILSLASH);
	local CQPOLaAD6JMF = CQeg8VaFZIz.getSkillSubState();
	local CQ9tQZeym3taZ7 = getIndexChangQingSword(CQeg8VaFZIz);
	switch(CQPOLaAD6JMF)
	{
	case 3:
		local CQvb49kYBU8rM = CQeg8VaFZIz.getVar("DevilSlashInfo").getInt(1);	
		CQeg8VaFZIz.sq_PlaySound("R_DEVILSLASH");
		if(CQvb49kYBU8rM <= 0 && CQeg8VaFZIz.isMyControlObject())
		{
			CQeg8VaFZIz.sq_IntVectClear();
			CQeg8VaFZIz.sq_IntVectPush(4);
			CQeg8VaFZIz.sq_AddSetStatePacket(STATE_DEVILSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		CQeg8VaFZIz.getVar("DevilSlashInfo").setInt(1, CQvb49kYBU8rM - 1);		
		CQeg8VaFZIz.resetHitObjectList();
		
		local CQDhQb1VzF = CQeg8VaFZIz.getVar("aniSpeedRate").getFloat(0);
		local CQR43oDPERjj = sq_GetCurrentFrameIndex(CQeg8VaFZIz);
		local CQiZpKYrfbF6Cy = CQeg8VaFZIz.getVar("DevilSlashInfo").getInt(4)*0.01;
		
		local CQ1Ph678rSY = [
			{
				[0] = [ "fire/slash_fire_1.ani" ],
				[2] = [ "fire/slash_fire_2.ani" ],
				[4] = [ "fire/slash_fire_3.ani" ],
				[6] = [ "fire/slash_fire_4.ani" ],
				[8] = [ "fire/slash_fire_5.ani" ],
				[10] = [ "fire/slash_fire_6.ani" ]
			},
			{
				[0] = [ "ice/slash_ice_1.ani" ],
				[2] = [ "ice/slash_ice_2.ani" ],
				[4] = [ "ice/slash_ice_3.ani" ],
				[6] = [ "ice/slash_ice_4.ani" ],
				[8] = [ "ice/slash_ice_5.ani" ],
				[10] = [ "ice/slash_ice_6.ani" ]
			},
			{
				[0] = [ "dark/slash_dark_n_1.ani", "dark/slash_dark_1.ani" ],
				[2] = [ "dark/slash_dark_n_2.ani", "dark/slash_dark_2.ani" ],
				[4] = [ "dark/slash_dark_n_3.ani", "dark/slash_dark_3.ani" ],
				[6] = [ "dark/slash_dark_n_4.ani", "dark/slash_dark_4.ani" ],
				[8] = [ "dark/slash_dark_n_5.ani", "dark/slash_dark_5.ani" ],
				[10] = [ "dark/slash_dark_n_6.ani", "dark/slash_dark_6.ani" ]
			},
			{
				[0] = [ "light/slash_light_1.ani" ],
				[2] = [ "light/slash_light_2.ani" ],
				[4] = [ "light/slash_light_3.ani" ],
				[6] = [ "light/slash_light_4.ani" ],
				[8] = [ "light/slash_light_5.ani" ],
				[10] = [ "light/slash_light_6.ani" ]
			},
			{
				[0] = [ "nothing/slash_mu_6.ani" ],
				[2] = [ "nothing/slash_mu_5.ani" ],
				[4] = [ "nothing/slash_mu_4.ani" ],
				[6] = [ "nothing/slash_mu_3.ani" ],
				[8] = [ "nothing/slash_mu_2.ani" ],
				[10] = [ "nothing/slash_mu_1.ani" ]
			}
		];
		local CQUyGcKZ39CGS = CQ1Ph678rSY[CQ9tQZeym3taZ7];
		local CQHnnuosbY = CQUyGcKZ39CGS[CQR43oDPERjj];
		
		foreach(index, name in CQHnnuosbY)
		{
			local CQjmNGvlPP3r = sq_AddDrawOnlyAniFromParent(CQeg8VaFZIz, "character/swordman/effect/animation/atdevilslash/" + name, 0 , 1 + index, 0);
			CQjmNGvlPP3r.getCurrentAnimation().setImageRateFromOriginal(CQiZpKYrfbF6Cy, CQiZpKYrfbF6Cy);
		}
		
		break;
	case 4:
		if(CQeg8VaFZIz.isCurrentCutomAniIndex(ATSWORDMAN_ANI_DEVILSLASH2DEGREE))
		{
			local CQETy484j7ibIY = [
				["fire/finish_slash.ani", "fire/finish_fire.ani" ],
				["ice/finish_slash.ani", "ice/finish_ice.ani" ],
				["dark/finish_dark_n.ani", "dark/finish_slash.ani", "dark/finish_dark.ani" ],
				["light/finish_slash.ani", "light/finish_light.ani" ],
				["nothing/finish_slash.ani", "nothing/finish_mu.ani" ]
			];
			
			if(CQX3OfUnj5L6B == 401)
			{
				local CQiZpKYrfbF6Cy = CQeg8VaFZIz.getVar("DevilSlashInfo").getInt(4)*0.01;
				foreach(index, name in CQETy484j7ibIY[CQ9tQZeym3taZ7])
				{
					local CQjmNGvlPP3r = sq_AddDrawOnlyAniFromParent(CQeg8VaFZIz, "character/swordman/effect/animation/atdevilslash/" + name, 150, 1 + index, 0);
					CQjmNGvlPP3r.getCurrentAnimation().setImageRateFromOriginal(CQiZpKYrfbF6Cy, CQiZpKYrfbF6Cy);
				}
			}
		}
		else 
		{
			local CQR43oDPERjj = sq_GetCurrentFrameIndex(CQeg8VaFZIz);
			local CQETy484j7ibIY = [
				["fire/napdo_fire.ani", "fire/napdo_slash_fire.ani" ],
				["ice/napdo_ice.ani", "ice/napdo_slash_ice.ani" ],
				["dark/napdo_dark.ani", "dark/napdo_slash_dark.ani", "dark/napdo_dark_n.ani" ],
				["light/napdo_light.ani", "light/napdo_slash_light.ani" ],
				["nothing/napdo_mu.ani", "nothing/napdo_slash_mu.ani" ]
			];
			
			local CQiZpKYrfbF6Cy = CQeg8VaFZIz.getVar("DevilSlashInfo").getInt(4)*0.01;
			foreach(index, name in CQETy484j7ibIY[CQ9tQZeym3taZ7])
			{
				if(CQR43oDPERjj == (index*2 + 1))
					CQeg8VaFZIz.sq_AddStateLayerAnimation(index*2 + 1, CQeg8VaFZIz.sq_CreateCNRDAnimation("effect/animation/atdevilslash/" + name), 0, 0);
			}
			
			if(CQX3OfUnj5L6B == 410)
			{
				CQeg8VaFZIz.sq_PlaySound("DEVILSLASH_EXP");
				if(!CQeg8VaFZIz.isMyControlObject()) break;
				CQeg8VaFZIz.sq_StartWrite();
				CQeg8VaFZIz.sq_WriteDword(SKILL_DEVILSLASH);
				CQeg8VaFZIz.sq_WriteDword(CQ9tQZeym3taZ7);									
				CQeg8VaFZIz.sq_WriteDword(CQeg8VaFZIz.getVar("DevilSlashInfo").getInt(0));		
				CQeg8VaFZIz.sq_WriteDword(CQeg8VaFZIz.getVar("DevilSlashInfo").getInt(4));		
				CQeg8VaFZIz.sq_SendCreatePassiveObjectPacket(24381, 0, 150, 0, 0);
			}
		}
		break;
	case 10:
		if(CQX3OfUnj5L6B == 406)	
		{
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQeg8VaFZIz, "character/swordman/effect/animation/atdevilslash/110lvequipment/attackeffect_00.ani", 150,0 ,80), CQeg8VaFZIz.getVar("aniSpeedRate").getFloat(0));
			
			if(!CQeg8VaFZIz.isMyControlObject()) break;
			sq_flashScreen(CQeg8VaFZIz,0, 240, 240, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQeg8VaFZIz, 15, 250);
		}
		break;
	}
	return true;
}

function onProcCon_DevilSlash(CQ7lXewna3N)
{
	if(!CQ7lXewna3N) return;
	local CQr8eP4M1UWye = CQ7lXewna3N.getSkillSubState();
	
	switch(CQr8eP4M1UWye)
	{
	case 1:
		local CQCBZNGDWF = CQ7lXewna3N.isDownSkillLastKey();
		local CQcFwhyyLRET = CQ7lXewna3N.sq_GetStateTimer();
		local CQAp5qxdhbh9m8 = sq_GetIntData(CQ7lXewna3N, SKILL_DEVILSLASH, 2) - sq_GetIntData(CQ7lXewna3N, SKILL_DEVILSLASH, 14);
		
		if(CQcFwhyyLRET > CQAp5qxdhbh9m8 || !CQCBZNGDWF)
		{
			CQ7lXewna3N.sq_IntVectClear();
			CQ7lXewna3N.sq_IntVectPush(2);
			CQ7lXewna3N.sq_IntVectPush(CQcFwhyyLRET + sq_GetIntData(CQ7lXewna3N, SKILL_DEVILSLASH, 14));
			CQ7lXewna3N.sq_IntVectPush(0);
			CQ7lXewna3N.sq_AddSetStatePacket(STATE_DEVILSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 3:
		if(IsIntervalATSwordman(CQ7lXewna3N, 10, "DevilSlashKey"))
		{
			CQ7lXewna3N.setSkillCommandEnable(SKILL_DEVILSLASH, true);		
			local CQdQaI5VASD = CQ7lXewna3N.sq_IsEnterSkill(SKILL_DEVILSLASH);
			sq_SetKeyxEnable(CQ7lXewna3N, E_ATTACK_COMMAND, true);
			
			if(CQdQaI5VASD != -1 || sq_IsEnterCommand(CQ7lXewna3N, E_ATTACK_COMMAND))
			{
				sq_BinaryStartWrite();
				sq_SendChangeSkillEffectPacket(CQ7lXewna3N, SKILL_DEVILSLASH);
			}
		}
		break;
	}
	
	useDrawSwordSkillCount(CQ7lXewna3N, CQ7lXewna3N.getCurrentSkillIndex());	
}


function ChangQingATSwordmanFun1DevilSlash(CQbzkVHP59, CQFdHfUxUW5O)
{
	local CQgMUUf7VPEyln = CQFdHfUxUW5O.readDword();
	
	local CQiH1ECZl7 = sq_GetCustomAttackInfo(CQbzkVHP59, 55);
	sq_SetCurrentAttackBonusRate(CQiH1ECZl7, CQFdHfUxUW5O.readDword());
	sq_SetCurrentAttackInfo(CQbzkVHP59, CQiH1ECZl7);
	local CQ1JUZswGwSl = { [0] = 74, [1] = 75, [2] = 73, [3] = 71, [4] = 72 };
	
	local CQUs19mTdIx9h9 = CQFdHfUxUW5O.readDword()/100.0;
	local CQHruvRLe5L = CQbzkVHP59.getCustomAnimation(CQ1JUZswGwSl[CQgMUUf7VPEyln]);
	CQHruvRLe5L.setImageRateFromOriginal(CQUs19mTdIx9h9, CQUs19mTdIx9h9);
	CQHruvRLe5L.setAutoLayerWorkAnimationAddSizeRate(CQUs19mTdIx9h9);
	sq_SetAttackBoundingBoxSizeRate(CQHruvRLe5L, CQUs19mTdIx9h9, CQUs19mTdIx9h9, CQUs19mTdIx9h9);
	CQbzkVHP59.setCurrentAnimation(CQHruvRLe5L);
}


function ChangQingATSwordmanFun3DevilSlash(CQjYfoSa2qq3j)
{
	if(CQjYfoSa2qq3j.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQjYfoSa2qq3j);
}


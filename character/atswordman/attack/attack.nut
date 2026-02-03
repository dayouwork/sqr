
function onProcCon_ATSwordmanStand(CQhrIIzZ9N5)
{
	if(!CQhrIIzZ9N5) return;
	
	sq_SetKeyxEnable(CQhrIIzZ9N5, E_SKILL_COMMAND, true);
	if(sq_IsEnterCommand(CQhrIIzZ9N5, E_SKILL_COMMAND))
	{
		local CQpYlC5wwYp9O = sq_GetSkill(CQhrIIzZ9N5, SKILL_CHAINSLASH);
		if(CQhrIIzZ9N5.sq_GetInputDirection(0) != 4 && CQpYlC5wwYp9O && !CQpYlC5wwYp9O.isInCoolTime())
			checkExecutableSkill_AtChainSlash(CQhrIIzZ9N5);
		else
		{
			CQpYlC5wwYp9O = sq_GetSkill(CQhrIIzZ9N5, SKILL_LIFTSLASH);
			if(CQpYlC5wwYp9O && !CQpYlC5wwYp9O.isInCoolTime())
				checkExecutableSkill_LiftSlash(CQhrIIzZ9N5);
		}
			
	}
	
}


function onProcCon_ATSwordmanDash(CQ3RLfHTHP)
{
	if(!CQ3RLfHTHP) return;
	onProcCon_ATSwordmanStand(CQ3RLfHTHP);
}



function onAfterSetState_ATSwordmanQuickStand(CQq3qnn4Y8SJ, CQKL3EdEIxxIES, CQTOpZXm3IL, CQst38aht5mUa)
{
	if(!CQq3qnn4Y8SJ) return;
	ChangQingMagicSword(CQq3qnn4Y8SJ, "sit");
	BodyCalldaimus(CQq3qnn4Y8SJ, "sit");
}



function onProcCon_ATSwordmanJump(CQ6bovUGZQ)
{
	if(!CQ6bovUGZQ) return;
	if(CQ6bovUGZQ.getZPos() == 0 && sq_GetCurrentFrameIndex(CQ6bovUGZQ) > 4)
		CQ6bovUGZQ.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}


function onSetState_ATSwordmanJumpAttack(CQehgofiUay9, CQX4FJAbS38MiA, CQ9Zb6eN7Us, CQtPNcTSpp)
{
	if(!CQehgofiUay9) return;
	CQehgofiUay9.sq_StopMove();
	CQehgofiUay9.sq_PlaySound("SW_DASHATK");
	local CQByty2vN1Gy = sq_GetCurrentAttackInfo(CQehgofiUay9);
	if(sq_GetSkillLevel(CQehgofiUay9, SKILL_HIDDENBLADE) > 0)	
	{
		sq_SetCurrentAttackBonusRate(CQByty2vN1Gy, CQehgofiUay9.sq_GetBonusRateWithPassive(SKILL_HIDDENBLADE , -1, 2, 1.0));
		CQehgofiUay9.applyBasicAttackUp(CQByty2vN1Gy, 15);
		sq_SetCurrentAttackInfo(CQehgofiUay9, CQByty2vN1Gy);
	}
	else
	{
		sq_SetCurrentAttackBonusRate(CQByty2vN1Gy, 200);
		CQehgofiUay9.applyBasicAttackUp(CQByty2vN1Gy, 15);
		sq_SetCurrentAttackInfo(CQehgofiUay9, CQByty2vN1Gy);
	}
	
	CQehgofiUay9.sq_SetStaticSpeedInfo(2, 2,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}
function onKeyFrameFlag_ATSwordmanJumpAttack(CQvn9GDdxbvUq1, CQDjt3WCJSC)
{
	if (!CQvn9GDdxbvUq1) return false;
	switch(CQDjt3WCJSC)
	{
	case 1:
		CQvn9GDdxbvUq1.resetHitObjectList();
		break;
	}
	return true;
}
function onAttack_ATSwordmanJumpAttack(CQR59l7WRNwxQ, CQi6PWKxWY, CQ1VzSo64Po3, CQnDZ1vIb7fZnG)
{
	onAttack_ChangeSword(CQR59l7WRNwxQ, CQi6PWKxWY, CQ1VzSo64Po3, CQnDZ1vIb7fZnG, false);
	onAttack_ChangeSword(CQR59l7WRNwxQ, CQi6PWKxWY, CQ1VzSo64Po3, CQnDZ1vIb7fZnG, true);
}


function onSetState_ATSwordmanDashAttack(CQGowk8wXx, CQhq5wLkkIlo, CQplwPQKi5KQct, CQ384BhE8qU)
{
	if(!CQGowk8wXx) return;
	CQGowk8wXx.sq_StopMove();
	local CQqBEgNmQaNRf = CQGowk8wXx.sq_GetVectorData(CQplwPQKi5KQct, 0);
	CQGowk8wXx.setSkillSubState(CQqBEgNmQaNRf);
	
	if(sq_GetSkillLevel(CQGowk8wXx, SKILL_HIDDENBLADE) > 0)	
	{
		CQGowk8wXx.sq_SetCurrentAnimation(CQqBEgNmQaNRf == 0 ? ATSWORDMAN_ANI_HIDDENBLADE_DASHATTACK:ATSWORDMAN_ANI_HIDDENBLADE_DASHATTACKSECOND);
		CQGowk8wXx.sq_SetCurrentAttackInfo(CQqBEgNmQaNRf == 0 ? ATSWORDMAN_ATK_HIDDENBLADE_DASHATTACK:ATSWORDMAN_ATK_HIDDENBLADE_DASHATTACKSECOND);
		CQGowk8wXx.sq_SetCurrentAttackBonusRate(CQGowk8wXx.sq_GetBonusRateWithPassive(SKILL_HIDDENBLADE, -1, 1,1.0));
		CQGowk8wXx.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQGowk8wXx), 15);
	}
	else if(sq_GetSkillLevel(CQGowk8wXx, SKILL_CALLDAIMUS) > 0)	
	{
		CQGowk8wXx.sq_SetCurrentAnimation(CQqBEgNmQaNRf == 0 ? ATSWORDMAN_ANI_CALLDAIMUSDASHATTACK1:ATSWORDMAN_ANI_CALLDAIMUSDASHATTACK2);
		BodyCalldaimus(CQGowk8wXx, CQqBEgNmQaNRf == 0 ? "CALLDAIMUSDASHATTACK1":"CALLDAIMUSDASHATTACK2");
		CQGowk8wXx.sq_SetCurrentAttackInfo(CQqBEgNmQaNRf == 0 ? ATSWORDMAN_ATK_CALLDAIMUSDASHATTACK:ATSWORDMAN_ATK_CALLDAIMUSDASHATTACKSECOND);
		CQGowk8wXx.sq_SetCurrentAttackBonusRate(150);
		CQGowk8wXx.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQGowk8wXx), 15);
	}
	else if(sq_GetSkillLevel(CQGowk8wXx, SKILL_PROFESSIONAL) > 0)	
	{
		CQGowk8wXx.sq_SetCurrentAnimation(CQqBEgNmQaNRf == 0 ? ATSWORDMAN_ANI_BLADEDASHATTACK01_BODY:ATSWORDMAN_ANI_BLADEDASHATTACK02_BODY);
		Body5Blade(CQGowk8wXx, "BLADEDASHATTACK0" + (CQqBEgNmQaNRf + 1).tostring() + "_body");
		CQGowk8wXx.sq_SetCurrentAttackInfo(CQqBEgNmQaNRf == 0 ? ATSWORDMAN_ATK_BLADEDASHATTACK1:ATSWORDMAN_ATK_BLADEDASHATTACK2);
		CQGowk8wXx.sq_SetCurrentAttackBonusRate(150);
		CQGowk8wXx.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQGowk8wXx), 15);
		if(CQqBEgNmQaNRf == 1) CQGowk8wXx.sq_PlaySound("R_SW_DASHATK_PROFESSIONAL");
	}
	else
	{
		CQGowk8wXx.sq_PlaySound("SW_DASHATK");
		CQGowk8wXx.setCurrentAnimation(CQGowk8wXx.sq_GetDashAttackAni());
		ChangQingMagicSword(CQGowk8wXx, "dashattack");
		local CQKFjqP2G3 = CQGowk8wXx.sq_GetDashAttackInfo();
		CQGowk8wXx.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQGowk8wXx), 15);
		sq_SetCurrentAttackInfo(CQGowk8wXx, CQKFjqP2G3);
	}
	
	local CQTpHswGcU7Z = CQGowk8wXx.sq_GetInputDirection(0)
	CQGowk8wXx.sq_SetStaticMoveInfo(0, 200, 200, false);
	CQGowk8wXx.sq_SetMoveDirection(CQGowk8wXx.getDirection(), ENUM_DIRECTION_NEUTRAL);
	
	CQGowk8wXx.sq_SetStaticSpeedInfo(2, 2,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}
function onProcCon_ATSwordmanDashAttack(CQsQnCjisFaS7W)
{
	if(!CQsQnCjisFaS7W) return;
	local CQ6zMfGRg1h = CQsQnCjisFaS7W.getSkillSubState();
	
	if(sq_GetSkillLevel(CQsQnCjisFaS7W, SKILL_HIDDENBLADE) > 0 && CQ6zMfGRg1h == 0)	
	{
		sq_SetKeyxEnable(CQsQnCjisFaS7W, E_ATTACK_COMMAND, true);
	
		if(sq_IsEnterCommand(CQsQnCjisFaS7W, E_ATTACK_COMMAND) && sq_GetCurrentFrameIndex(CQsQnCjisFaS7W) >= 5)
		{
			CQsQnCjisFaS7W.sq_IntVectClear();
			CQsQnCjisFaS7W.sq_IntVectPush(1);
			CQsQnCjisFaS7W.sq_AddSetStatePacket(115, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	else if(sq_GetSkillLevel(CQsQnCjisFaS7W, SKILL_CALLDAIMUS) > 0 && CQ6zMfGRg1h == 0)	
	{
		sq_SetKeyxEnable(CQsQnCjisFaS7W, E_ATTACK_COMMAND, true);
	
		if(sq_IsEnterCommand(CQsQnCjisFaS7W, E_ATTACK_COMMAND) && sq_GetCurrentFrameIndex(CQsQnCjisFaS7W) >= 4)
		{
			CQsQnCjisFaS7W.sq_IntVectClear();
			CQsQnCjisFaS7W.sq_IntVectPush(1);
			CQsQnCjisFaS7W.sq_AddSetStatePacket(115, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	else if(sq_GetSkillLevel(CQsQnCjisFaS7W, SKILL_PROFESSIONAL) > 0 && CQ6zMfGRg1h == 0)	
	{
		sq_SetKeyxEnable(CQsQnCjisFaS7W, E_ATTACK_COMMAND, true);
	
		if(sq_IsEnterCommand(CQsQnCjisFaS7W, E_ATTACK_COMMAND) && sq_GetCurrentFrameIndex(CQsQnCjisFaS7W) >= 6)
		{
			CQsQnCjisFaS7W.sq_IntVectClear();
			CQsQnCjisFaS7W.sq_IntVectPush(1);
			CQsQnCjisFaS7W.sq_AddSetStatePacket(115, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	
}
function onEndCurrentAni_ATSwordmanDashAttack(CQe9unyNtbDQ9)
{
	if(!CQe9unyNtbDQ9) return;
	if(!CQe9unyNtbDQ9.sq_IsMyControlObject()) return;
	CQe9unyNtbDQ9.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}
function onKeyFrameFlag_ATSwordmanDashAttack(CQXNMExuLS, CQ9GuZ6YndXv)
{
	if (!CQXNMExuLS) return false;
	switch(CQ9GuZ6YndXv)
	{
	case 1010:
		CQXNMExuLS.sq_StopMove();
		break;
	}
	return true;
}
function onAttack_ATSwordmanDashAttack(CQtad8J9AYQ, CQBeAviA6P25M, CQvccifro7, CQDYCJCzBxdF)
{
	if(!CQtad8J9AYQ || CQDYCJCzBxdF)	return false;
	if(!CQBeAviA6P25M.isObjectType(17)) 	return false;
	onAttack_ChangeSword(CQtad8J9AYQ, CQBeAviA6P25M, CQvccifro7, CQDYCJCzBxdF, false);
	onAttack_ChangeSword(CQtad8J9AYQ, CQBeAviA6P25M, CQvccifro7, CQDYCJCzBxdF, true);
	return true;
}



function onSetState_ATSwordmanAttack(CQRRr6sXzIOECD, CQi26xmIH5T, CQ1KeyRQfqHvV, CQUI6GV5Ia)
{
	if(!CQRRr6sXzIOECD) return;
	local CQHWs3rK33B6 = CQRRr6sXzIOECD.sq_GetVectorData(CQ1KeyRQfqHvV, 0);
	CQRRr6sXzIOECD.setSkillSubState(CQHWs3rK33B6);
	CQRRr6sXzIOECD.sq_StopMove();
	
	local CQjvTllpbUrVIy = sq_GetCurrentAttackInfo(CQRRr6sXzIOECD);
	if(sq_GetSkillLevel(CQRRr6sXzIOECD, SKILL_INNERBLADE) > 0)	
	{
		CQRRr6sXzIOECD.sq_SetCurrentAnimation(ATSWORDMAN_ATTACK_ANI[1][CQHWs3rK33B6]);	
		ChangQingMagicSword(CQRRr6sXzIOECD, "innerbladeattack" + (CQHWs3rK33B6 + 1).tostring());
		CQRRr6sXzIOECD.sq_SetCurrentAttackInfo(ATSWORDMAN_ATTACK_ATK[1][CQHWs3rK33B6]);
		sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), 100 + 30*CQHWs3rK33B6);
		CQRRr6sXzIOECD.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), 8);
	}
	else if(sq_GetSkillLevel(CQRRr6sXzIOECD, SKILL_HIDDENBLADE) > 0)	
	{
		CQRRr6sXzIOECD.sq_SetCurrentAnimation(ATSWORDMAN_ANI_HIDDENBLADE_ATTAK1 + CQHWs3rK33B6);	
		CQRRr6sXzIOECD.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_HIDDENBLADE_ATTAK1 + CQHWs3rK33B6);
		sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), CQRRr6sXzIOECD.sq_GetBonusRateWithPassive(SKILL_HIDDENBLADE , -1, 0, 1.0));
		CQRRr6sXzIOECD.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), 8);
	}
	else if(sq_GetSkillLevel(CQRRr6sXzIOECD, SKILL_CALLDAIMUS) > 0)	
	{
		CQRRr6sXzIOECD.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CALLDAIMUSATTACK1 + CQHWs3rK33B6);	
		BodyCalldaimus(CQRRr6sXzIOECD, "CALLDAIMUSATTACK" + (CQHWs3rK33B6 + 1).tostring());
		CQRRr6sXzIOECD.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_CALLDAIMUSATTACK1 + CQHWs3rK33B6);
		sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), 100 + 30*CQHWs3rK33B6);
		CQRRr6sXzIOECD.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), 8);
	}
	else if(sq_GetSkillLevel(CQRRr6sXzIOECD, SKILL_PROFESSIONAL) > 0)	
	{
		CQRRr6sXzIOECD.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLADEATTACK01_BODY + CQHWs3rK33B6);	
		Body5Blade(CQRRr6sXzIOECD, "bladeattack0" + (CQHWs3rK33B6 + 1).tostring() + "_body");
		CQRRr6sXzIOECD.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BLADEATTACK1 + CQHWs3rK33B6);
		sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), 100 + 30*CQHWs3rK33B6);
		CQRRr6sXzIOECD.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), 8);
		
		if(CQHWs3rK33B6 == 0) CQRRr6sXzIOECD.sq_PlaySound("R_PROFESSIONAL_START");
		else if(CQHWs3rK33B6 == 1) CQRRr6sXzIOECD.sq_PlaySound("R_PROFESSIONAL_SWORD");
		else if(CQHWs3rK33B6 == 2) CQRRr6sXzIOECD.sq_PlaySound("PROFESSIONAL_KICK");
		else if(CQHWs3rK33B6 == 3) CQRRr6sXzIOECD.sq_PlaySound("PROFESSIONAL_END_SLASH");
	}
	else if(CNSquirrelAppendage.sq_IsAppendAppendage(CQRRr6sXzIOECD, "character/atswordman/4_vegabond/dualweapon/ap_dualweapon.nut"))	
	{
		local CQEgJr3jZF5 = CNSquirrelAppendage.sq_GetAppendage(CQRRr6sXzIOECD, "character/atswordman/4_vegabond/dualweapon/ap_dualweapon.nut");
		local CQ43mSF2j1paO = CQEgJr3jZF5.getVar("info").get_vector(0);
		local CQQL21toub = (CQEgJr3jZF5.getVar("info").get_vector(1)*(1.0 + CQHWs3rK33B6*0.25)).tointeger();
		CQRRr6sXzIOECD.sq_SetCurrentAnimation(ATSWORDMAN_ATTACK_ANI[4][CQ43mSF2j1paO][CQHWs3rK33B6]);	
		CQRRr6sXzIOECD.sq_SetCurrentAttackInfo(ATSWORDMAN_ATTACK_ATK[4][CQ43mSF2j1paO][CQHWs3rK33B6]);
		sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), CQQL21toub);
		CQRRr6sXzIOECD.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), 8);
		if(CQHWs3rK33B6 == 1) CQRRr6sXzIOECD.sq_PlaySound("R_SW_2ATK");
		if(CQHWs3rK33B6 == 2) CQRRr6sXzIOECD.sq_PlaySound("R_SW_3ATK");
	}
	else
	{
		CQRRr6sXzIOECD.setCurrentAnimation(CQRRr6sXzIOECD.sq_GetAttackAni(CQHWs3rK33B6));
		ChangQingMagicSword(CQRRr6sXzIOECD, "attack" + (CQHWs3rK33B6 + 1).tostring());
		local CQjvTllpbUrVIy = CQRRr6sXzIOECD.sq_GetDefaultAttackInfo(CQHWs3rK33B6);
		sq_SetCurrentAttackInfo(CQRRr6sXzIOECD, CQjvTllpbUrVIy);
		sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), 100 + 30*CQHWs3rK33B6);
		CQRRr6sXzIOECD.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQRRr6sXzIOECD), 8);
	}
		
	CQRRr6sXzIOECD.sq_SetStaticMoveInfo(0, CQHWs3rK33B6 == 0 ? 0:50, CQHWs3rK33B6 == 0 ? 0:50, false);
	CQRRr6sXzIOECD.sq_SetMoveDirection(CQRRr6sXzIOECD.getDirection(), ENUM_DIRECTION_NEUTRAL);
		
	CQRRr6sXzIOECD.sq_SetStaticSpeedInfo(2, 2,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}
function onProc_ATSwordmanAttack(CQly1wLRq9xUEW)
{
	if(!CQly1wLRq9xUEW) return;
	if(CQly1wLRq9xUEW.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQly1wLRq9xUEW.getDirection()))
		CQly1wLRq9xUEW.sq_SetStaticMoveInfo(0, 0, 0, false);
	else if(CQly1wLRq9xUEW.sq_GetInputDirection(0) == CQly1wLRq9xUEW.getDirection())
		CQly1wLRq9xUEW.sq_SetStaticMoveInfo(0, 80, 80, false);
}
function onProcCon_ATSwordmanAttack(CQzIvfAUdj)
{
	if(!CQzIvfAUdj) return;
	ForceUseATSwordman(CQzIvfAUdj, 169, [1,1, sq_GetIntData(CQzIvfAUdj, 169, 0)], 6);	
	onProcCon_ATSwordmanStand(CQzIvfAUdj);
	
	local CQWi7SeS19mWOj = CQzIvfAUdj.getSkillSubState();
	local CQFtQd2dmR58f = sq_GetCurrentFrameIndex(CQzIvfAUdj);	
	
	local CQ5qrLU9zG1bK = ATSWORDMAN_ATTACK_FREAMINDEX[0];	
	if(sq_GetSkillLevel(CQzIvfAUdj, SKILL_INNERBLADE) > 0)	
		CQ5qrLU9zG1bK = ATSWORDMAN_ATTACK_FREAMINDEX[1];
	else if(sq_GetSkillLevel(CQzIvfAUdj, SKILL_HIDDENBLADE) > 0)	
		CQ5qrLU9zG1bK = ATSWORDMAN_ATTACK_FREAMINDEX[2];
	if(sq_GetSkillLevel(CQzIvfAUdj, SKILL_CALLDAIMUS) > 0)	
		CQ5qrLU9zG1bK = ATSWORDMAN_ATTACK_FREAMINDEX[3];
	else if(sq_GetSkillLevel(CQzIvfAUdj, SKILL_PROFESSIONAL) > 0)	
		CQ5qrLU9zG1bK = ATSWORDMAN_ATTACK_FREAMINDEX[5];
	
	local CQqH5ysCSeJDB = CQ5qrLU9zG1bK[CQWi7SeS19mWOj];					
	if(CQFtQd2dmR58f >= CQqH5ysCSeJDB)
	{
		sq_SetKeyxEnable(CQzIvfAUdj, E_ATTACK_COMMAND, true);
		if(sq_IsEnterCommand(CQzIvfAUdj, E_ATTACK_COMMAND))
		{
			if(CQWi7SeS19mWOj == (CQ5qrLU9zG1bK.len() - 1))
			{
				
				return;
			}
			else
			{
				CQzIvfAUdj.sq_IntVectClear();
				CQzIvfAUdj.sq_IntVectPush(CQWi7SeS19mWOj + 1);
				CQzIvfAUdj.sq_AddSetStatePacket(38, STATE_PRIORITY_IGNORE_FORCE, true);
			}
		}
	}
}
function onKeyFrameFlag_ATSwordmanAttack(CQKaEGqWlLnp, CQTej3gxpTNwNO)
{
	if (!CQKaEGqWlLnp) return false;
	local CQsrHlB7NEW = CQKaEGqWlLnp.getSkillSubState();
	switch(CQTej3gxpTNwNO)
	{
	case 1010:
		if(CQsrHlB7NEW > 1)
			CQKaEGqWlLnp.sq_StopMove();
		break;
	}
	return true;
}
function onEndCurrentAni_ATSwordmanAttack(CQ6YUrOIeJ6g1)
{
	if(!CQ6YUrOIeJ6g1) return;
	if(!CQ6YUrOIeJ6g1.sq_IsMyControlObject()) return;
	CQ6YUrOIeJ6g1.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}
function onAttack_ATSwordmanAttack(CQeRMSlwJh, CQX2u13TRogX, CQxKMjFKOMDDVs, CQPIuwtE4Rc)
{
	onAttack_ChangeSword(CQeRMSlwJh, CQX2u13TRogX, CQxKMjFKOMDDVs, CQPIuwtE4Rc, false);
	onAttack_ChangeSword(CQeRMSlwJh, CQX2u13TRogX, CQxKMjFKOMDDVs, CQPIuwtE4Rc, true);
}

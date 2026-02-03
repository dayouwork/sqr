
ATSWORDMANGIGASLASHCPSTATIC <- 0
function checkExecutableSkill_GigaSlash(CQgy6oTU3O)
{
	if (!CQgy6oTU3O) return false;
	local CQoneK2gv6Fm = CQgy6oTU3O.sq_IsUseSkill(SKILL_GIGASLASH);
	
	if (CQoneK2gv6Fm)
	{
		CQgy6oTU3O.sq_IntVectClear();
		CQgy6oTU3O.sq_IntVectPush(CQgy6oTU3O.sq_GetIntData(SKILL_GIGASLASH, 5) != ATSWORDMANGIGASLASHCPSTATIC ? 10:0);
		CQgy6oTU3O.sq_AddSetStatePacket(STATE_GIGASLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_GigaSlash(CQ2k56FFZwYzx3)
{
	if (!CQ2k56FFZwYzx3) return false;
	return true;
}

function onSetState_GigaSlash(CQmTactujsC, CQH7kyzRu4w1, CQjVJG4B7m3LkD, CQEDm4pAqHi)
{
	if(!CQmTactujsC) return;
	local CQLo1lbYF2 = CQmTactujsC.sq_GetVectorData(CQjVJG4B7m3LkD, 0);
	CQmTactujsC.setSkillSubState(CQLo1lbYF2);
	local CQlqiW99xnPp = sq_GetSkillLevel(CQmTactujsC, SKILL_GIGASLASH);

	CQmTactujsC.sq_StopMove();
	CQmTactujsC.sq_ZStop();
	switch(CQLo1lbYF2)
	{
	case 0:
		CQmTactujsC.sq_PlaySound("SW_GIGASLASH");
		CQmTactujsC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GIGASLASHREADY);
		if(CQmTactujsC.isMyControlObject())
			sq_flashScreen(CQmTactujsC,200,550,100,102,sq_RGB(0,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		break;
	case 1:
		CQmTactujsC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GIGASLASHSTART);
		
		CQmTactujsC.sq_SetMoveDirection(CQmTactujsC.getDirection(), ENUM_DIRECTION_NEUTRAL);
		CQmTactujsC.sq_SetStaticMoveInfo(0, 300, -100, false);
		if(CQmTactujsC.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQmTactujsC.getDirection()))
			CQmTactujsC.sq_SetStaticMoveInfo(0, 0, -100, false);
		else if(CQmTactujsC.sq_GetInputDirection(1) == 2)
			CQmTactujsC.sq_SetStaticMoveInfo(0, 600, -100, false);	
		break;
	case 2:
		CQmTactujsC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GIGASLASHBLOW);
		if(CQmTactujsC.sq_GetVectorData(CQjVJG4B7m3LkD, 1) != -1)
			sq_MoveToNearMovablePos(CQmTactujsC, CQmTactujsC.sq_GetVectorData(CQjVJG4B7m3LkD, 1), CQmTactujsC.sq_GetVectorData(CQjVJG4B7m3LkD, 2), 0, CQmTactujsC.getXPos(), CQmTactujsC.getYPos(), CQmTactujsC.getZPos(), 500, -1, 3);
		sq_AddDrawOnlyAniFromParent(CQmTactujsC, "character/swordman/effect/animation/atgigaslash/screeneffect/atgigaslash_screen01.ani", 0, 0, 0);
		
		if(CQmTactujsC.isMyControlObject())
		{
			sq_SetMyShake(CQmTactujsC,8,400);
			sq_flashScreen(CQmTactujsC,0,0,200,255,sq_RGB(255,255,255),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
			
			CQmTactujsC.sq_StartWrite();
			CQmTactujsC.sq_WriteDword(SKILL_GIGASLASH);
			CQmTactujsC.sq_WriteDword(CQmTactujsC.sq_GetBonusRateWithPassive(SKILL_GIGASLASH, STATE_GIGASLASH, 0,1.0));	
			CQmTactujsC.sq_WriteDword(CQmTactujsC.sq_GetIntData(SKILL_GIGASLASH, 4));							
			CQmTactujsC.sq_SendCreatePassiveObjectPacket(24381, 0, 0, -1, 0);
		}
		break;
	case 10:
		CQmTactujsC.sq_PlaySound("SW_GIGASLASH");
		CQmTactujsC.setCurrentAnimation(null);
		sq_AddDrawOnlyAniFromParent(CQmTactujsC, "passiveobject/changqing_751675335_new/atswordman/animation/atragnarok/start/rstartmaina_01.ani", 0, 1, 0);
		sq_AddDrawOnlyAniFromParent(CQmTactujsC, "character/swordman/effect/animation/atblackout/landingdust_00.ani", -100, 1, 0);
		
		break;
	}
	CQmTactujsC.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onProcCon_GigaSlash(CQIl1DZXaDlw74)
{
	if(!CQIl1DZXaDlw74) return;
	local CQ78i1ErRfJ = CQIl1DZXaDlw74.getSkillSubState();
	if(CQ78i1ErRfJ == 10)
	{
		CQIl1DZXaDlw74.setSkillCommandEnable(SKILL_GIGASLASH, true);		
		local CQrBfmnzWvng8 = CQIl1DZXaDlw74.sq_IsEnterSkill(SKILL_GIGASLASH);
		if(CQrBfmnzWvng8 != -1)
		{
			local CQCFSsf5KA = getFormaidableTarget(CQIl1DZXaDlw74, 500);
			local CQcpYXAsb8WX = CQCFSsf5KA ? sq_GetDistancePos(CQCFSsf5KA.getXPos(), CQIl1DZXaDlw74.getDirection(), -100):CQIl1DZXaDlw74.getXPos();
			local CQAQVdeQPc6D42 = CQCFSsf5KA ? CQCFSsf5KA.getYPos():CQIl1DZXaDlw74.getYPos();
			
			CQIl1DZXaDlw74.sq_IntVectClear();
			CQIl1DZXaDlw74.sq_IntVectPush(2);
			CQIl1DZXaDlw74.sq_IntVectPush(CQcpYXAsb8WX);
			CQIl1DZXaDlw74.sq_IntVectPush(CQAQVdeQPc6D42);
			CQIl1DZXaDlw74.sq_AddSetStatePacket(STATE_GIGASLASH, STATE_PRIORITY_IGNORE_FORCE, true);
			return;
		}
		sq_SetKeyxEnable(CQIl1DZXaDlw74, E_JUMP_COMMAND, true);
		if(CQIl1DZXaDlw74.sq_GetStateTimer() > 1000 || sq_IsEnterCommand(CQIl1DZXaDlw74, E_JUMP_COMMAND))
		{
			CQIl1DZXaDlw74.sq_IntVectClear();
			CQIl1DZXaDlw74.sq_IntVectPush(2);
			CQIl1DZXaDlw74.sq_IntVectPush(-1);
			CQIl1DZXaDlw74.sq_AddSetStatePacket(STATE_GIGASLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
}

function onEndCurrentAni_GigaSlash(CQdzWbkj5OE)
{
	if(!CQdzWbkj5OE) return;
	if(!CQdzWbkj5OE.isMyControlObject()) return;
	local CQyd7p1Ji6gwZ = CQdzWbkj5OE.getSkillSubState();
	switch(CQyd7p1Ji6gwZ)
	{
	case 2:
		CQdzWbkj5OE.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQdzWbkj5OE.sq_IntVectClear();
		CQdzWbkj5OE.sq_IntVectPush(CQyd7p1Ji6gwZ + 1);
		CQdzWbkj5OE.sq_IntVectPush(-1);
		CQdzWbkj5OE.sq_AddSetStatePacket(STATE_GIGASLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function ChangQingATSwordmanFun1GigaSlash(CQIIHCLHfnOg, CQjlBaHhfvZ)
{
	local CQFaIY61G4Z4HH = sq_GetCustomAttackInfo(CQIIHCLHfnOg, 143);
	sq_SetCurrentAttackBonusRate(CQFaIY61G4Z4HH, CQjlBaHhfvZ.readDword());
	sq_SetCurrentAttackInfo(CQIIHCLHfnOg, CQFaIY61G4Z4HH);
	sq_CreateDrawOnlyObject(CQIIHCLHfnOg, "character/swordman/effect/animation/atgigaslash/atgigaslash_blow_front_crack02.ani", ENUM_DRAWLAYER_NORMAL, true);
	
	setCurrentAnimationFromCutomIndex(CQIIHCLHfnOg, 284);
	changQingATSwordmanMyAnimationS(CQIIHCLHfnOg, CQjlBaHhfvZ.readDword()*0.01);
}


function ChangQingATSwordmanFun3GigaSlash(CQgeliJFdmq)
{
	if(CQgeliJFdmq.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQgeliJFdmq);
}


function ChangQingATSwordmanFun5GigaSlash(CQorKHinsH2DK, CQ2Yq5vf22)
{
	if(!CQorKHinsH2DK || !CQorKHinsH2DK.isMyControlObject()) return false;
	sq_flashScreen(CQorKHinsH2DK,0, 0, 200, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
	sq_SetMyShake(CQorKHinsH2DK, 8, 400);
	return true;
}

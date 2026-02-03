
function checkExecutableSkill_FistOfExplosion(CQtcEmjKEZU9k)
{
	if (!CQtcEmjKEZU9k) return false;
	local CQBfjaGQM7 = CQtcEmjKEZU9k.sq_IsUseSkill(SKILL_FISTOFEXPLOSION);
	
	if (CQBfjaGQM7)
	{
		CQtcEmjKEZU9k.sq_IntVectClear();
		CQtcEmjKEZU9k.sq_IntVectPush(0);
		CQtcEmjKEZU9k.sq_AddSetStatePacket(STATE_FISTOFEXPLOSION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_FistOfExplosion(CQv1HXyjrwWJ)
{
	if (!CQv1HXyjrwWJ) return false;
	return true;
}

function onSetState_FistOfExplosion(CQDJUdx2KK6ORd, CQRsGb5pgka, CQgGf5DKZYNK, CQmPXaOgVjD)
{
	if(!CQDJUdx2KK6ORd) return;
	local CQOwq4huRl = CQDJUdx2KK6ORd.sq_GetVectorData(CQgGf5DKZYNK, 0);
	CQDJUdx2KK6ORd.setSkillSubState(CQOwq4huRl);
	local CQNyxFou4X = sq_GetSkillLevel(CQDJUdx2KK6ORd, SKILL_FISTOFEXPLOSION);

	CQDJUdx2KK6ORd.sq_StopMove();
	switch(CQOwq4huRl)
	{
	case 0:
		CQDJUdx2KK6ORd.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FISTOFEXPLOSION_CASTSTART_BODY);
		CQDJUdx2KK6ORd.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON,false);
		break;
	case 1:
		CQDJUdx2KK6ORd.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FISTOFEXPLOSION_CASTLOOP_BODY);
		break;
	case 2:
		CQDJUdx2KK6ORd.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FISTOFEXPLOSION_SHOOT_BODY);
		break;
	}
	local CQWVKQZvri = CQDJUdx2KK6ORd.sq_GetIntData(SKILL_FISTOFEXPLOSION, 8)*0.01;
	if(CQOwq4huRl != 1)
		CQDJUdx2KK6ORd.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	else
		CQDJUdx2KK6ORd.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0 + CQWVKQZvri, 1.0 + CQWVKQZvri);
}

function onEndState_FistOfExplosion(CQVDqOEd3NAB, CQYo3VhSbvzGp2)
{
	if(!CQVDqOEd3NAB) return;
	if(CQYo3VhSbvzGp2 != STATE_FISTOFEXPLOSION)
		CQVDqOEd3NAB.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, true);
}

function onEndCurrentAni_FistOfExplosion(CQSqpRNWXAK)
{
	if(!CQSqpRNWXAK) return;
	if(!CQSqpRNWXAK.isMyControlObject()) return;
	local CQflhmPxjVmWQ = CQSqpRNWXAK.getSkillSubState();
	switch(CQflhmPxjVmWQ)
	{
	case 2:
		CQSqpRNWXAK.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQSqpRNWXAK.sq_IntVectClear();
		CQSqpRNWXAK.sq_IntVectPush(CQflhmPxjVmWQ + 1);
		CQSqpRNWXAK.sq_AddSetStatePacket(STATE_FISTOFEXPLOSION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_FistOfExplosion(CQu9FawCux, CQGNbXkI7Otk)
{
	if (!CQu9FawCux) return false;
	local CQhGNd1wq67 = sq_GetSkillLevel(CQu9FawCux, SKILL_FISTOFEXPLOSION);
	local CQpHbbu6FlaBe = CQu9FawCux.getSkillSubState();
	switch(CQGNbXkI7Otk)
	{
	case 401:
		CQu9FawCux.sq_PlaySound("FIST_HELLFIRE_BURST");
		if(CQu9FawCux.isMyControlObject())
		{
			sq_flashScreen(CQu9FawCux,0, 0, 150, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQu9FawCux, 7, 180);
			
			CQu9FawCux.sq_StartWrite();
			CQu9FawCux.sq_WriteDword(SKILL_FISTOFEXPLOSION);
			CQu9FawCux.sq_WriteDword(CQu9FawCux.sq_GetBonusRateWithPassive(SKILL_FISTOFEXPLOSION, STATE_FISTOFEXPLOSION, 2,1.0));		
			CQu9FawCux.sq_WriteDword(CQu9FawCux.sq_GetBonusRateWithPassive(SKILL_FISTOFEXPLOSION, STATE_FISTOFEXPLOSION, 1,1.0));		
			CQu9FawCux.sq_WriteDword(CQu9FawCux.sq_GetIntData(SKILL_FISTOFEXPLOSION, 3));												
			CQu9FawCux.sq_WriteDword(CQu9FawCux.sq_GetIntData(SKILL_FISTOFEXPLOSION, 2));												
			CQu9FawCux.sq_WriteDword(CQu9FawCux.sq_GetLevelData(SKILL_FISTOFEXPLOSION, 0, CQhGNd1wq67));								
			CQu9FawCux.sq_WriteDword(CQu9FawCux.sq_GetIntData(SKILL_FISTOFEXPLOSION, 7));												
			CQu9FawCux.sq_SendCreatePassiveObjectPacket(24381, 0, 25, 0, 85);
		}
		break;
	case 402:
		break;
	}
	return true;
}


function ChangQingATSwordmanFun1FistOfExplosion(CQ3aNpcKxa, CQqetK6Ea4Fs)
{
	local CQKc97Jk1kYWkT = sq_GetCustomAttackInfo(CQ3aNpcKxa, 175);
	sq_SetCurrentAttackBonusRate(CQKc97Jk1kYWkT, CQqetK6Ea4Fs.readDword());
	sq_SetCurrentAttackInfo(CQ3aNpcKxa, CQKc97Jk1kYWkT);
	
	CQ3aNpcKxa.getVar().push_vector(CQqetK6Ea4Fs.readDword());	
	local CQTfPYi3Wp6 = CQqetK6Ea4Fs.readDword()*0.01;		
	CQ3aNpcKxa.getVar().push_vector(CQqetK6Ea4Fs.readDword());	
	CQ3aNpcKxa.getVar().push_vector(CQqetK6Ea4Fs.readDword());	
	CQ3aNpcKxa.getVar().push_vector(CQqetK6Ea4Fs.readDword());	
	
	setCurrentAnimationFromCutomIndex(CQ3aNpcKxa, 343);
	changQingATSwordmanMyAnimationS(CQ3aNpcKxa, CQTfPYi3Wp6);
	changQingATSwordmanMyAnimationS(sq_AddDrawOnlyAniFromParent(CQ3aNpcKxa, "passiveobject/changqing_751675335_new/atswordman/animation/atfistofexplosion/shootback_04.ani", 0, -1, 0), CQTfPYi3Wp6);
	
	if(CQ3aNpcKxa.isMyControlObject())
		CQ3aNpcKxa.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}


function ChangQingATSwordmanFun2FistOfExplosion(CQs1xuYpL2akT, CQ6JZHCUnn, CQesz5sgAiDd)
{
	switch(CQ6JZHCUnn)
	{
	case 11:
		sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(CQs1xuYpL2akT), CQs1xuYpL2akT.getVar().get_vector(0));
		CQs1xuYpL2akT.setTimeEvent(0, CQs1xuYpL2akT.getVar().get_vector(1) + 600, 1, false);
		break;
	}
}


function ChangQingATSwordmanFun4FistOfExplosion(CQXrZzqF5Nc1g4, CQxYwtguivZ, CQPR5DBvVAQPh)
{
	if(CQXrZzqF5Nc1g4.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQXrZzqF5Nc1g4);
	return false;	
}


function ChangQingATSwordmanFun6FistOfExplosion(CQ93E2OBlV, CQtLjTlAGxum, CQVOHe3WdO9zf, CQYtUCF9s6)
{
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQtLjTlAGxum, "character/atswordman/4_vegabond/fistofexplosion/ap_fistofexplosion.nut"))
	{
		local CQSbHftX2lT1 = CNSquirrelAppendage.sq_AppendAppendage(CQtLjTlAGxum, CQ93E2OBlV, SKILL_FISTOFEXPLOSION, false, "character/atswordman/4_vegabond/fistofexplosion/ap_fistofexplosion.nut", true);				 
		if(CQSbHftX2lT1) 
		{
			CQSbHftX2lT1.getVar().setBool(0, false);
			CQSbHftX2lT1.getVar("info").clear_vector();
			CQSbHftX2lT1.getVar("info").push_vector(CQ93E2OBlV.getVar().get_vector(1));
			CQSbHftX2lT1.getVar("info").push_vector(CQ93E2OBlV.getVar().get_vector(2));
			CQSbHftX2lT1.getVar("info").push_vector(500/CQ93E2OBlV.getVar().get_vector(2));
			CQSbHftX2lT1.getVar("info").push_vector(CQ93E2OBlV.getVar().get_vector(3));
		}
	}
    return 0;
}

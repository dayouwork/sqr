
function appendage_onStart_LustHand(CQRB4RL5f)
{
	
}

function checkExecutableSkill_LustHand(CQiFEmpKIRf)
{
	if (!CQiFEmpKIRf) return false;
	local CQ1pjsgq = CQiFEmpKIRf.sq_IsUseSkill(SKILL_LUSTHAND);
	
	if (CQ1pjsgq)
	{
		CQiFEmpKIRf.sq_IntVectClear();
		CQiFEmpKIRf.sq_IntVectPush(0);
		CQiFEmpKIRf.sq_AddSetStatePacket(STATE_LUSTHAND, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_LustHand(CQUQHXBjbD)
{
	if (!CQUQHXBjbD) return false;
	return true;
}

function onSetState_LustHand(CQHzndO2XdKc, CQjdGnQpk, CQEMnpjniPN, CQ4HMLMR)
{
	if(!CQHzndO2XdKc) return;
	local CQQau7yFQe = CQHzndO2XdKc.sq_GetVectorData(CQEMnpjniPN, 0);
	CQHzndO2XdKc.setSkillSubState(CQQau7yFQe);
	local CQLedYxyMIao = sq_GetSkillLevel(CQHzndO2XdKc, SKILL_LUSTHAND);

	switch(CQQau7yFQe)
	{
	case 0:
		CQHzndO2XdKc.sq_StopMove();
		if(IsOnDepravitySevenSins(CQHzndO2XdKc))
			CQHzndO2XdKc.setCurrentAnimation(CQHzndO2XdKc.getVar().GetAnimationMap("lusthandatk01_demon", "character/priest/atanimation/lusthandatk01_demon.ani"));
		else
			CQHzndO2XdKc.sq_SetCurrentAnimation(ANI_6_LUSTHANDATK01_BODY);
		
		CQHzndO2XdKc.getVar("LustHandDamager").clear_obj_vector();	
		CQHzndO2XdKc.getVar("LustHandPos").clear_vector();			
		break;
	case 1:
		CQHzndO2XdKc.sq_SetCurrentAnimation(ANI_6_LUSTHANDATK02_BODY);
		
		break;
	case 2:
		if(IsOnDepravitySevenSins(CQHzndO2XdKc))
			CQHzndO2XdKc.setCurrentAnimation(CQHzndO2XdKc.getVar().GetAnimationMap("lusthandatk03effa_demon", "character/priest/atanimation/lusthandatk03effa_demon.ani"));
		else
			CQHzndO2XdKc.sq_SetCurrentAnimation(ANI_6_LUSTHANDATK03BODY_BODY);
		
		CQHzndO2XdKc.sq_SetCurrentAttackInfo(ATK_LUSTHANDSWINGCUT);
		local CQlcAi5Yx = CQHzndO2XdKc.sq_GetBonusRateWithPassive(SKILL_LUSTHAND, STATE_LUSTHAND, 1,1.0);
		CQHzndO2XdKc.sq_SetCurrentAttackBonusRate(CQlcAi5Yx);
		
		for(local CQIfcHHBaQD = 0; CQIfcHHBaQD < CQHzndO2XdKc.getVar("LustHandDamager").get_obj_vector_size(); CQIfcHHBaQD++)
		{
			local CQ71C5uP = CQHzndO2XdKc.getVar("LustHandDamager").get_obj_vector(CQIfcHHBaQD);
			CQ71C5uP = sq_GetCNRDObjectToActiveObject(CQ71C5uP);
			if(CQ71C5uP)
				CNSquirrelAppendage.sq_RemoveAppendage(CQ71C5uP, "character/atpriest/_4temptress/lusthand/ap_lusthand.nut");
		}
		
		if(!CQHzndO2XdKc.isMyControlObject()) break;
		sq_flashScreen(CQHzndO2XdKc,10, 50, 60, 76, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQHzndO2XdKc, 2, 100);
		break;
	}
	if(CQQau7yFQe != 0)
		CQHzndO2XdKc.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_LustHand(CQrJcxccW3)
{
	if(!CQrJcxccW3) return;
	if(!CQrJcxccW3.isMyControlObject()) return;
	local CQCsXtX8LUQ6 = CQrJcxccW3.getSkillSubState();
	switch(CQCsXtX8LUQ6)
	{
	case 0:
		CQrJcxccW3.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 2:
		CQrJcxccW3.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQrJcxccW3.sq_IntVectClear();
		CQrJcxccW3.sq_IntVectPush(CQCsXtX8LUQ6 + 1);
		CQrJcxccW3.sq_AddSetStatePacket(STATE_LUSTHAND, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_LustHand(CQcIeFaXn)
{
	if(!CQcIeFaXn) return;
	local CQAW63meARu = CQcIeFaXn.getSkillSubState();
	switch(CQAW63meARu)
	{
	case 1:
		local CQNvsTRl = CQcIeFaXn.getXPos();
		local CQbgTrV5oSOr = CQcIeFaXn.getVar("LustHandPos").get_vector(0);
		local CQF4JAIaB = CQcIeFaXn.getYPos();
		local CQRZmMTqwWH = CQcIeFaXn.getVar("LustHandPos").get_vector(1);
		
		local CQiPJU2jGPn6 = sq_GetCurrentAnimation(CQcIeFaXn);
		local CQ1ymEDHd = CQiPJU2jGPn6.getDelaySum(false);
		local CQUn1ZWoser = CQcIeFaXn.sq_GetStateTimer();
		local CQHji9ln = sq_GetUniformVelocity(CQNvsTRl, CQbgTrV5oSOr, CQUn1ZWoser, CQ1ymEDHd);
		local CQj5Rv3Mv5 = sq_GetUniformVelocity(CQF4JAIaB, CQRZmMTqwWH, CQUn1ZWoser, CQ1ymEDHd);
		if(CQcIeFaXn.isMovablePos(CQHji9ln, CQj5Rv3Mv5))
		{
			sq_setCurrentAxisPos(CQcIeFaXn, 0, CQHji9ln);
			sq_setCurrentAxisPos(CQcIeFaXn, 1, CQj5Rv3Mv5);
		}
		break;
	}
}

function onChangeSkillEffect_LustHand(CQEXDopDZQgb, CQ4AvJbbj, CQQuV69fShx)
{
	if(!CQEXDopDZQgb) return;
	if(CQ4AvJbbj != SKILL_LUSTHAND) return;
	local CQLUYcZV = CQQuV69fShx.readDword();
	
}

function onKeyFrameFlag_LustHand(CQlkVyEtqG, CQI6WGncNR1J)
{
	if (!CQlkVyEtqG) return false;
	local CQ7784N7x = CQlkVyEtqG.getSkillSubState();
	local CQrBIlPOES8 = sq_GetSkillLevel(CQlkVyEtqG, SKILL_LUSTHAND);
	switch(CQI6WGncNR1J)
	{
	case 400:
		if(CQlkVyEtqG.isMyControlObject() && CQ7784N7x == 0 && IsOnDepravitySevenSins(CQlkVyEtqG))	
		{
			local CQCFlWwe = CQlkVyEtqG.sq_GetBonusRateWithPassive(SKILL_LUSTHAND, STATE_LUSTHAND, 0,1.0);
			local CQcpLDkTrW = CQlkVyEtqG.sq_GetIntData(SKILL_LUSTHAND, 5);		
			
			CQlkVyEtqG.sq_StartWrite();
			CQlkVyEtqG.sq_WriteDword(SKILL_LUSTHAND);
			CQlkVyEtqG.sq_WriteDword(CQCFlWwe);
			CQlkVyEtqG.sq_WriteDword(CQcpLDkTrW);
			CQlkVyEtqG.sq_SendCreatePassiveObjectPacket(24382, 0, 103, 0, 81);
		}
		return true;
	case 404:	
		if(CQlkVyEtqG.isMyControlObject() && CQ7784N7x == 0)	
		{
			local CQCFlWwe = CQlkVyEtqG.sq_GetBonusRateWithPassive(SKILL_LUSTHAND, STATE_LUSTHAND, 0,1.0);
			local CQcpLDkTrW = CQlkVyEtqG.sq_GetIntData(SKILL_LUSTHAND, 5);		
			
			CQlkVyEtqG.sq_StartWrite();
			CQlkVyEtqG.sq_WriteDword(SKILL_LUSTHAND);
			CQlkVyEtqG.sq_WriteDword(CQCFlWwe);
			CQlkVyEtqG.sq_WriteDword(CQcpLDkTrW);
			CQlkVyEtqG.sq_SendCreatePassiveObjectPacket(24382, 0, 103, 0, 81);
		}
		return true;
	case 401:
		
		return true;
	}
	return true;
}


function po_setCustomData_LustHand(CQb9qwcm, CQFN3P63kL)
{
    local CQgGpNJHi54y = sq_GetCustomAttackInfo(CQb9qwcm, 97);
    sq_SetCurrentAttackBonusRate(CQgGpNJHi54y, CQFN3P63kL.readDword());
    sq_SetCurrentAttackInfo(CQb9qwcm, CQgGpNJHi54y);
	
	local CQoEhgioV = CQb9qwcm.getCustomAnimation(144);
	local CQ2wFqYgQJf = CQFN3P63kL.readDword() / 200.0;
	CQoEhgioV.setImageRateFromOriginal(CQ2wFqYgQJf, CQ2wFqYgQJf);
	CQoEhgioV.setAutoLayerWorkAnimationAddSizeRate(CQ2wFqYgQJf);
	sq_SetAttackBoundingBoxSizeRate(CQoEhgioV, CQ2wFqYgQJf, CQ2wFqYgQJf, CQ2wFqYgQJf);
	CQb9qwcm.setCurrentAnimation(CQoEhgioV);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_LUSTHAND, po_setCustomData_LustHand);


function po_onEndCurrentAni_LustHand(CQmxbI7M)
{
    if(CQmxbI7M.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQmxbI7M);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_LUSTHAND, po_onEndCurrentAni_LustHand);


function po_procAppend_LustHand(CQJdFCsidU)
{
	local CQkMbfqvaFK3 = CQJdFCsidU.getTopCharacter();
	CQkMbfqvaFK3 = sq_GetCNRDObjectToSQRCharacter(CQkMbfqvaFK3);
	if(!CQkMbfqvaFK3 || CQkMbfqvaFK3.getState() != STATE_LUSTHAND)
	{
		if(CQJdFCsidU.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQJdFCsidU);
	}
	
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_LUSTHAND,po_procAppend_LustHand);

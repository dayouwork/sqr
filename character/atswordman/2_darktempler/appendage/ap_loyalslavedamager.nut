
function sq_AddFunctionName(CQsXThPtg3FRg)
{
	CQsXThPtg3FRg.sq_AddFunctionName("proc", "proc_appendage_LoyalSlaveDamager")
	CQsXThPtg3FRg.sq_AddFunctionName("onStart", "onStart_appendage_LoyalSlaveDamager")
	CQsXThPtg3FRg.sq_AddFunctionName("onEnd", "onEnd_appendage_LoyalSlaveDamager")
	CQsXThPtg3FRg.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_LoyalSlaveDamager")
}

function onStart_appendage_LoyalSlaveDamager(CQ6AKqwctjv3)
{
	if(!CQ6AKqwctjv3)	return;
	local CQeumI4VZoCX3D = CQ6AKqwctjv3.getParent();
	
	return;
}

function onVaildTimeEnd_appendage_LoyalSlaveDamager(CQXU2VGOU1w)
{
	if(!CQXU2VGOU1w) return;

	local CQxkofyeSb3o5 = CQXU2VGOU1w.getParent();
	local CQP6gUx76u = CQXU2VGOU1w.getSource();

	if(!CQP6gUx76u || !CQxkofyeSb3o5) {
		CQXU2VGOU1w.setValid(false);
		return;
	}
	
	local CQ9CFJ6LoNfc = CNSquirrelAppendage.sq_AppendAppendage(CQxkofyeSb3o5, CQP6gUx76u, SKILL_LOYALSLAVE, false, "character/atswordman/2_darktempler/appendage/ap_loyalslavecool.nut", true);
	CQ9CFJ6LoNfc.getAppendageInfo().setValidTime(CQXU2VGOU1w.getVar("info").get_vector(1));
	
}

function proc_appendage_LoyalSlaveDamager(CQtDv5JaBYPR1y)
{
	if(!CQtDv5JaBYPR1y)	return;
	local CQBoDxUTwPl = CQtDv5JaBYPR1y.getParent();
	local CQvqvtf3HCJX2 = CQtDv5JaBYPR1y.getSource();
	CQvqvtf3HCJX2 = sq_GetCNRDObjectToSQRCharacter(CQvqvtf3HCJX2);
	if(!CQvqvtf3HCJX2 || !CQBoDxUTwPl) {
		CQtDv5JaBYPR1y.setValid(false);
		return;
	}
	
	if(CQtDv5JaBYPR1y.getVar("effect").get_obj_vector_size() == 0)	
	{
		local CQDlBFCHfx = CQBoDxUTwPl.getCurrentAnimation() ? sq_GetObjectHeight(CQBoDxUTwPl):20;
		local CQR8t3smIINF = sq_AddDrawOnlyAniFromParent(CQBoDxUTwPl, "passiveobject/changqing_751675335_new/atswordman/animation/atloyalslave/loyalservant_start_body.ani", 0, 0, CQDlBFCHfx);
		sq_moveWithParent(CQBoDxUTwPl, CQR8t3smIINF);
		CQtDv5JaBYPR1y.getVar("effect").push_obj_vector(CQR8t3smIINF);
	}
	else
	{
		local CQR8t3smIINF = CQtDv5JaBYPR1y.getVar("effect").get_obj_vector(0);
		if(CQR8t3smIINF)
		{
			local CQ1FOrRMbT6 = CQR8t3smIINF.getCurrentAnimation();
			if(sq_IsEnd(CQ1FOrRMbT6) && sq_GetAniFrameNumber(CQ1FOrRMbT6, 0) == 5)
			{
				destroyObjectByVar(CQtDv5JaBYPR1y, "effect");
				local CQDlBFCHfx = CQBoDxUTwPl.getCurrentAnimation() ? sq_GetObjectHeight(CQBoDxUTwPl):20;
				local CQR8t3smIINF = sq_AddDrawOnlyAniFromParent(CQBoDxUTwPl, "passiveobject/changqing_751675335_new/atswordman/animation/atloyalslave/loyalservant_repeat_body.ani", 0, 0, CQDlBFCHfx);
				sq_moveWithParent(CQBoDxUTwPl, CQR8t3smIINF);
				CQtDv5JaBYPR1y.getVar("effect").push_obj_vector(CQR8t3smIINF);
			}
		}
	}
	
	if(!CQvqvtf3HCJX2.isMyControlObject()) return;
	local CQjwzjlNijD6 = CQtDv5JaBYPR1y.getVar("info").get_vector(0);	
	if(IsIntervalATSwordman(CQtDv5JaBYPR1y, CQjwzjlNijD6, "interval"))
	{
		local  CQExLQ3S7ocVPc = CQvqvtf3HCJX2.sq_GetSkillLoad(SKILL_EVOLVE);
		if(!CQExLQ3S7ocVPc) return;
		
		local CQ4dQOFtq1Z = sq_GetSkillLevel(CQvqvtf3HCJX2, SKILL_EVOLVE);
		local CQQM4Bt9NbQaA = CQvqvtf3HCJX2.sq_GetLevelData(SKILL_EVOLVE, 0, CQ4dQOFtq1Z);
		local CQIHER8Cxu = CQvqvtf3HCJX2.sq_GetLevelData(SKILL_EVOLVE, 2, CQ4dQOFtq1Z);
		local CQ7shmLOaBubui = sq_getRandom(0, 99);
		if(CQ7shmLOaBubui > CQIHER8Cxu) return;
		
		local CQrrGspxRY9 = CQExLQ3S7ocVPc.getRemainLoadNumber();
		if(CQrrGspxRY9 + 1 <= CQQM4Bt9NbQaA)
		{
			CQExLQ3S7ocVPc.increaseLoadCount(1);
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQvqvtf3HCJX2, SKILL_EVOLVE);
		}
	}
	return;
}


function onEnd_appendage_LoyalSlaveDamager(CQCYnXb6WPI6i)
{
	if(!CQCYnXb6WPI6i)	return;
	destroyObjectByVar(CQCYnXb6WPI6i, "effect");
	
	local CQcRGd9LLC = CQCYnXb6WPI6i.getParent();
	CQcRGd9LLC = sq_GetCNRDObjectToActiveObject(CQcRGd9LLC);
	if(!CQcRGd9LLC) return;
	
	if(!CQcRGd9LLC.isMovablePos(CQcRGd9LLC.getXPos(), CQcRGd9LLC.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQcRGd9LLC,200);
	return;
}

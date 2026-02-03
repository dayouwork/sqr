
function sq_AddFunctionName(CQlXeINE)
{
	CQlXeINE.sq_AddFunctionName("proc", "proc_appendage_DemonicLanceControl")
	CQlXeINE.sq_AddFunctionName("onStart", "onStart_appendage_DemonicLanceControl")
	CQlXeINE.sq_AddFunctionName("onEnd", "onEnd_appendage_DemonicLanceControl")
	CQlXeINE.sq_AddFunctionName("onApplyHpDamage", "onApplyHpDamage_appendage_DemonicLanceControl")
}

function onApplyHpDamage_appendage_DemonicLanceControl(CQIA6VPkPG, CQ7usRw, CQrUTUjGU)
{
	local CQCTJaMUVSr = CQIA6VPkPG.getParent();
	CQCTJaMUVSr = sq_GetCNRDObjectToSQRCharacter(CQCTJaMUVSr);
	if(!CQCTJaMUVSr) return CQ7usRw;
	
	local CQc7mXAg = sq_GetSkillLevel(CQCTJaMUVSr, SKILL_DEMONICLANCECONTROL);	
	local CQAV29xFGY = sq_GetSkillLevel(CQCTJaMUVSr, SKILL_VETERAN);				
	local CQdDob5 = CQCTJaMUVSr.getWeaponSubType();								
	if(CQdDob5 != 1) return CQ7usRw;
	
	local CQyo2pHve = sq_GetLevelData(CQCTJaMUVSr, SKILL_DEMONICLANCECONTROL, 2, CQc7mXAg);		
	local CQNqiKiB2xx = CQCTJaMUVSr.getHpMax()*CQyo2pHve*0.01;						
	if(CQAV29xFGY > 0)
	{
		local CQblR7YA = sq_GetIntData(CQCTJaMUVSr, SKILL_VETERAN, 0)*0.01;
		local CQF8Dc7WO5 = sq_GetIntData(CQCTJaMUVSr, SKILL_VETERAN, 1)*0.01;
		local CQ29vus = CQCTJaMUVSr.getHp().tofloat()/CQCTJaMUVSr.getHpMax().tofloat();	
		if(CQ29vus <= CQblR7YA)	
		{
			CQyo2pHve += sq_GetLevelData(CQCTJaMUVSr, SKILL_VETERAN, CQ29vus <= CQF8Dc7WO5 ? 7:2, CQc7mXAg);
			CQNqiKiB2xx = CQCTJaMUVSr.getHpMax()*CQyo2pHve*0.01;						
			if(CQNqiKiB2xx > CQ7usRw)	
			{
				sq_SendMessage(CQCTJaMUVSr, OBJECT_MESSAGE_SUPERARMOR, 1, 0);
				sq_PostDelayedMessage(CQCTJaMUVSr, OBJECT_MESSAGE_SUPERARMOR, 0, 0, 50);
				return CQ7usRw;
			}
		}
	}
	
	if(CQNqiKiB2xx > CQ7usRw && CQCTJaMUVSr.getState() > 20)	
	{
		sq_SendMessage(CQCTJaMUVSr, OBJECT_MESSAGE_SUPERARMOR, 1, 0);
		sq_PostDelayedMessage(CQCTJaMUVSr, OBJECT_MESSAGE_SUPERARMOR, 0, 0, 50);
	}
	
	return CQ7usRw;
}


function proc_appendage_DemonicLanceControl(CQmNBHmXyay)
{
	if(!CQmNBHmXyay)	return;
	local CQJGW4RI = CQmNBHmXyay.getParent();
	if(!CQJGW4RI)
	{
		CQmNBHmXyay.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DemonicLanceControl(CQkE8zVlmU)
{
	if(!CQkE8zVlmU)	return;
	local CQawWtI = CQkE8zVlmU.getParent();
	
	return;
}

function onEnd_appendage_DemonicLanceControl(CQ5x8DqKz)
{
	if(!CQ5x8DqKz)	return;
	
	local CQwdI22QEbv = CQ5x8DqKz.getParent();
	CQwdI22QEbv = sq_GetCNRDObjectToActiveObject(CQwdI22QEbv);
	if(!CQwdI22QEbv) return;
	
	if(!CQwdI22QEbv.isMovablePos(CQwdI22QEbv.getXPos(), CQwdI22QEbv.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQwdI22QEbv,200);
	return;
}

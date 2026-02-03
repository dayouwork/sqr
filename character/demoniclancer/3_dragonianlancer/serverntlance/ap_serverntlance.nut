
function sq_AddFunctionName(CQ4BJbek)
{
	CQ4BJbek.sq_AddFunctionName("proc", "proc_appendage_ServerntLance")
	CQ4BJbek.sq_AddFunctionName("onStart", "onStart_appendage_ServerntLance")
	CQ4BJbek.sq_AddFunctionName("onEnd", "onEnd_appendage_ServerntLance")
	CQ4BJbek.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_ServerntLance")
	CQ4BJbek.sq_AddFunctionName("onStartMap", "onStartMap_appendage_ServerntLance")
}

function onStartMap_appendage_ServerntLance(CQQFUpk3VM)
{
	if(!CQQFUpk3VM) return;

	local CQLEHL1 = CQQFUpk3VM.getParent();

	if(!CQLEHL1)
	{
		CQQFUpk3VM.setValid(false);
		return;
	}

}

function onAttackParent_appendage_ServerntLance(CQlwU7DUp, CQrx1YW2dBn, CQCdiu7Ged, CQcMfHK, CQAHS5oRY)
{
	if(!CQlwU7DUp) return;
	local CQdaYzvNIzE = CQlwU7DUp.getParent();
	local CQyeSt8A = CQlwU7DUp.getSource();
	CQyeSt8A = sq_GetCNRDObjectToSQRCharacter(CQyeSt8A);
	if(!CQdaYzvNIzE || !CQyeSt8A) return;
	
	local CQNrYFLYyL = sq_GetSkill(CQyeSt8A, SKILL_SERVERNTLANCE);
	if(!CQNrYFLYyL) return;
	if(CQNrYFLYyL.isSealFunction()) return;
	
	if(CQrx1YW2dBn.isObjectType(273))
	{
		local CQbYC2q = CQlwU7DUp.getVar("info").get_vector(2);
		shootLance_ServerntLance(CQyeSt8A, CQbYC2q);
	}
	else if(CQrx1YW2dBn.isObjectType(33))
	{
		local CQbYC2q = CQlwU7DUp.getVar("info").get_vector(2);
		shootLance_ServerntLance(CQyeSt8A, CQbYC2q);
	}
}

function proc_appendage_ServerntLance(CQg27rNrDJq)
{
	if(!CQg27rNrDJq)	return;
	local CQoKIAPz = CQg27rNrDJq.getParent();
	local CQoKIAPz = sq_GetCNRDObjectToSQRCharacter(CQoKIAPz);
	if(!CQoKIAPz)
	{
		CQg27rNrDJq.setValid(false);
		return;
	}
	if(!CQoKIAPz.isMyControlObject()) return;
	
	
	local CQmtKhj = CQoKIAPz.sq_GetSkillLoad(SKILL_SERVERNTLANCE);
	if(!CQmtKhj)	
	{
		CQoKIAPz.sq_AddSkillLoad(SKILL_SERVERNTLANCE, 117, 0, CQg27rNrDJq.getVar("info").get_vector(0));
		CQmtKhj = CQoKIAPz.sq_GetSkillLoad(SKILL_SERVERNTLANCE);
		CQmtKhj.setStartCool();
		
		local CQHbTQGQr = CQg27rNrDJq.getVar("coolT").get_ct_vector(0);
		if (!CQHbTQGQr)
		{
			CQg27rNrDJq.getVar("coolT").clear_ct_vector();
			CQg27rNrDJq.getVar("coolT").push_ct_vector();
			CQHbTQGQr = CQg27rNrDJq.getVar("coolT").get_ct_vector(0);
			CQHbTQGQr.Reset();
			CQHbTQGQr.Start(10000,0);
			CQg27rNrDJq.getVar("shootCool").setBool(0, false);
		}
		
		CQoKIAPz.getVar("lanceObject").clear_obj_vector();
	}
	else
	{
		local CQjhKOykJy = CQmtKhj.getRemainLoadNumber();
		local CQvSAfq4UL = CQoKIAPz.getVar("lanceObject").get_obj_vector_size();	
		if(!CQmtKhj.isCooling())	
		{
			if(CQjhKOykJy < 5)
			{
				local CQXYLAym = CQg27rNrDJq.getVar("info").get_vector(1);
				if((CQjhKOykJy + CQXYLAym) > 5)
					CQXYLAym = (CQjhKOykJy + CQXYLAym) - 5;	
				CQmtKhj.increaseLoadCount(CQXYLAym);
				if(CQmtKhj.getRemainLoadNumber() < 5)
					CQmtKhj.setStartCool();
				
				for(local CQQPomHj4W8 = 0; CQQPomHj4W8 < CQXYLAym; CQQPomHj4W8++)
				{
					local CQLygau1 = 0;
					if(CQvSAfq4UL < 5)	
					{
						sq_BinaryStartWrite();
						sq_BinaryWriteDword(SKILL_SERVERNTLANCE);
						sq_BinaryWriteDword(0);
						sq_BinaryWriteDword(CQvSAfq4UL + CQQPomHj4W8);		
						sq_BinaryWriteDword(CQg27rNrDJq.getVar("info").get_vector(5));	
						sq_BinaryWriteDword(-60 + 20*(CQvSAfq4UL + CQQPomHj4W8));		
						sq_SendCreatePassiveObjectPacket(CQoKIAPz, 24384, 0, -60 + (CQvSAfq4UL + CQQPomHj4W8)*20, -1, 90, CQoKIAPz.getDirection());
					}
					else
					{
						for(local CQlnFXfFCz = 0; CQlnFXfFCz < CQvSAfq4UL; CQlnFXfFCz++)
						{
							local CQrjb9CnT = CQoKIAPz.getVar("lanceObject").get_obj_vector(CQlnFXfFCz);
							CQrjb9CnT = sq_GetCNRDObjectToCollisionObject(CQrjb9CnT);
							if(!CQrjb9CnT) continue;
							if(CQrjb9CnT.getState() == 22)
							{
							
								CQLygau1++;
								CQrjb9CnT.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
								break;
							}
							else if(CQrjb9CnT.getState() == 21 || CQrjb9CnT.getState() == 22)
							{
								CQLygau1++;
							}
						}
						
						local CQjhKOykJy = CQmtKhj.getRemainLoadNumber();
						local CQcXvpmB = CQjhKOykJy - CQLygau1;
						if(CQcXvpmB > 0)
						{
							for(local CQAABKRywE = 0; CQAABKRywE < CQcXvpmB; CQAABKRywE++)
							{
								for(local CQdSt7V = 0; CQdSt7V < 5; CQdSt7V++)
								{
									local CQrjb9CnT = CQoKIAPz.getVar("lanceObject").get_obj_vector(CQdSt7V);
									CQrjb9CnT = sq_GetCNRDObjectToCollisionObject(CQrjb9CnT);
									if(!CQrjb9CnT) continue;
									if(CQrjb9CnT.getState() != 21 && CQrjb9CnT.getState() != 20 && CQrjb9CnT.getState() != 23)
									{
										CQrjb9CnT.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
										break;
									}
								}
							}
						}
					}
					
				}
			}
			else	
			{
				if(IsInterval_DemonicLancer(CQg27rNrDJq, 300, "check"))
				{
					for(local CQlnFXfFCz = 0; CQlnFXfFCz < CQvSAfq4UL; CQlnFXfFCz++)
					{
						local CQrjb9CnT = CQoKIAPz.getVar("lanceObject").get_obj_vector(CQlnFXfFCz);
						CQrjb9CnT = sq_GetCNRDObjectToCollisionObject(CQrjb9CnT);
						if(!CQrjb9CnT) continue;
				
						if(CQrjb9CnT.getState() != 20 && CQrjb9CnT.getState() != 21 && CQrjb9CnT.getState() != 23)
						{
						
							CQrjb9CnT.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
						}
					}
				}
			}
		}
		
		local CQF8Z5FltR = CQg27rNrDJq.getVar("info").get_vector(4);	
		local CQHbTQGQr = CQg27rNrDJq.getVar("coolT").get_ct_vector(0);
		if(!CQHbTQGQr)
		{
			CQg27rNrDJq.getVar("coolT").clear_ct_vector();
			CQg27rNrDJq.getVar("coolT").push_ct_vector();
			CQHbTQGQr = CQg27rNrDJq.getVar("coolT").get_ct_vector(0);
			CQHbTQGQr.Reset();
			CQHbTQGQr.Start(10000,0);
		}
		local CQoFZtzsU = CQHbTQGQr.Get();
		if(CQoFZtzsU > CQF8Z5FltR)	
			CQg27rNrDJq.getVar("shootCool").setBool(0, true);
		else	
		{
			CQg27rNrDJq.getVar("shootCool").setBool(0, false);
			sq_GetSkill(CQoKIAPz, SKILL_SERVERNTLANCE).setCommandEnable(false);
		}
	}
	
	return;
}

function onEnd_appendage_ServerntLance(CQ2pQDLTScN)
{
	if(!CQ2pQDLTScN)	return;
	local CQmQ42p4 = CQ2pQDLTScN.getParent();
	local CQmQ42p4 = sq_GetCNRDObjectToSQRCharacter(CQmQ42p4);
	if(!CQmQ42p4) return;
	if(!CQmQ42p4.isMyControlObject()) return;
	
	local CQk9je9 = CQmQ42p4.sq_GetSkillLoad(SKILL_SERVERNTLANCE);
	if(CQk9je9)
		CQmQ42p4.sq_RemoveSkillLoad(SKILL_SERVERNTLANCE);
	return;
}

function onStart_appendage_ServerntLance(CQaNGAZhe)
{
	if(!CQaNGAZhe)	return;
	local CQ5GnME1JLF = CQaNGAZhe.getParent();
	
	return;
}

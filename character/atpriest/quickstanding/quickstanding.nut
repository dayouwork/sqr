
function onSetState_QuickStanding(CQ4VgHGOc8F, CQQDo4yx, CQLoRzx6gI, CQlqDt5IW5wp)
{	
	if(!CQ4VgHGOc8F) return;
	local CQrlvDHwL = CQ4VgHGOc8F.sq_GetVectorData(CQLoRzx6gI, 0);
	CQ4VgHGOc8F.setSkillSubState(CQrlvDHwL);
	if(IsOnHolyFlame(CQ4VgHGOc8F))
		CQ4VgHGOc8F.sq_AddStateLayerAnimation(4,CQ4VgHGOc8F.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/sit.ani"), 0, 0);
	
	switch(CQrlvDHwL)
	{
	case 190:
		if(IsOnDepravitySevenSins(CQ4VgHGOc8F))
			CQ4VgHGOc8F.setCurrentAnimation(CQ4VgHGOc8F.getVar().GetAnimationMap("TemptressWeakingSit", "character/priest/atanimation/demonization_sit.ani"))
		
		break;
	}

}

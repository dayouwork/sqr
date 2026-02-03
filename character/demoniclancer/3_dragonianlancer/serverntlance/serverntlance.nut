
function checkExecutableSkill_ServerntLance(CQsX1PQiohq)
{
	if (!CQsX1PQiohq) return false;
	local CQ5AiB3 = CQsX1PQiohq.sq_IsUseSkill(SKILL_SERVERNTLANCE);
	
	if (CQ5AiB3)
	{
		local CQwuRgFMw = false;
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQsX1PQiohq, "character/demoniclancer/3_dragonianlancer/serverntlance/ap_serverntlance.nut"))
		{
			local CQZUDqySHv8 = CNSquirrelAppendage.sq_GetAppendage(CQsX1PQiohq, "character/demoniclancer/3_dragonianlancer/serverntlance/ap_serverntlance.nut");
			local CQ8mYsxt = CQZUDqySHv8.getVar("info").get_vector(2);
			shootLance_ServerntLance(CQsX1PQiohq, CQ8mYsxt);
		}
		return CQwuRgFMw;
	}
	return false;
}

function checkCommandEnable_ServerntLance(CQWTSC5)
{
	if (!CQWTSC5) return false;
	return true;
}


function po_setCustomData_ServerntLance(CQV7YdHC2, CQYVVnnWtOv)
{
	local CQSDWEdx = CQYVVnnWtOv.readDword();
	if(CQSDWEdx == 0)
	{
		CQV7YdHC2.getVar().push_vector(CQYVVnnWtOv.readDword());	
		CQV7YdHC2.getVar().push_vector(CQYVVnnWtOv.readDword());	
		CQV7YdHC2.getVar("pos").push_vector(CQYVVnnWtOv.readDword());
		CQV7YdHC2.getVar().push_vector(CQYVVnnWtOv.readDword());	
		
		local CQfo7LX6jl = CQV7YdHC2.getParent();
		CQfo7LX6jl = sq_GetCNRDObjectToSQRCharacter(CQfo7LX6jl);
		if(!CQfo7LX6jl)
		{
			if(CQV7YdHC2.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQV7YdHC2);
			return;
		}
		
		CQV7YdHC2.getVar("TimeStart").setBool(0, false);			
		CQV7YdHC2.getVar("Time").push_vector(0, 0);				
		CQV7YdHC2.getVar("ChrPos").clear_vector();
		CQV7YdHC2.getVar("ChrPos").push_vector(CQV7YdHC2.getXPos());		
		CQV7YdHC2.getVar("ChrPos").push_vector(sq_GetDistancePos(CQfo7LX6jl.getXPos(), CQfo7LX6jl.getDirection(), CQV7YdHC2.getVar("pos").get_vector(0)));		
		CQV7YdHC2.getVar("ChrPos").push_vector(CQV7YdHC2.getYPos());		
		CQV7YdHC2.getVar("ChrPos").push_vector(CQfo7LX6jl.getYPos() - 1);		
		CQV7YdHC2.getVar("ChrPos").push_vector(CQV7YdHC2.getZPos());		
		CQV7YdHC2.getVar("ChrPos").push_vector(CQfo7LX6jl.getZPos() + 90);		
		
		CQV7YdHC2.setTimeEvent(0, 70, 0, false);
		CQV7YdHC2.setMapFollowParent(CQfo7LX6jl);
		CQV7YdHC2.setMapFollowType(1);
		if(CQV7YdHC2.isMyControlObject())
		{
			CQfo7LX6jl.getVar("lanceObject").push_obj_vector(CQV7YdHC2);
			CQV7YdHC2.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
		}
	}
	else if(CQSDWEdx == 1)	
	{
		local CQfo7LX6jl = CQV7YdHC2.getParent();
		CQfo7LX6jl = sq_GetCNRDObjectToSQRCharacter(CQfo7LX6jl);
		if(!CQfo7LX6jl)
		{
			if(CQV7YdHC2.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQV7YdHC2);
			return;
		}
		local CQMllvUw7 = sq_GetCustomAttackInfo(CQV7YdHC2, 60);
		sq_SetCurrentAttackBonusRate(CQMllvUw7, CQYVVnnWtOv.readDword());
		CQfo7LX6jl.applyBasicAttackUp(CQMllvUw7, 8);
		sq_SetCurrentAttackInfo(CQV7YdHC2, CQMllvUw7);
		local CQn8LifTqkR = CQYVVnnWtOv.readDword();
		CQV7YdHC2.getVar("info").setFloat(0, CQYVVnnWtOv.readFloat());
		
		if(CQV7YdHC2.isMyControlObject())
		{
			local CQGBlJSK = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQGBlJSK);
			sq_IntVectorPush(CQGBlJSK, CQn8LifTqkR);
			CQV7YdHC2.addSetStatePacket(10, CQGBlJSK, STATE_PRIORITY_AUTO, false, "");
		}
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SERVERNTLANCE, po_setCustomData_ServerntLance);


function po_setState_ServerntLance(CQhGK5rEx1, CQpEqxT, CQ3w3y22R)
{
    switch(CQpEqxT)
    {
    case 20:	
		local CQqxpFDGWNM = {[0] = 44, [1] = 50, [2] = 56, [3] = 61, [4] = 67};
		local CQKdg3Wi = CQhGK5rEx1.getVar().get_vector(0);
		 setCurrentAnimationFromCutomIndex(CQhGK5rEx1, CQqxpFDGWNM[CQKdg3Wi]);
		sq_Rewind(CQhGK5rEx1.getCurrentAnimation());
        break;
    case 21:	
		local CQqxpFDGWNM = {[0] = 46, [1] = 49, [2] = 55, [3] = 65, [4] = 69};
		local CQKdg3Wi = CQhGK5rEx1.getVar().get_vector(0);
		setCurrentAnimationFromCutomIndex(CQhGK5rEx1, CQqxpFDGWNM[CQKdg3Wi]);
		sq_Rewind(CQhGK5rEx1.getCurrentAnimation());
        break;
    case 22:	
		local CQ6aFSoSk = sq_GetVectorData(CQ3w3y22R, 0);
		local CQesb1vYiIF = sq_GetVectorData(CQ3w3y22R, 1);
		local CQXrBj99 = (CQ6aFSoSk != 0 && CQesb1vYiIF != 0) ? sq_Atan2( CQ6aFSoSk.tofloat(), CQesb1vYiIF.tofloat()):0.0;
		
		setCurrentAnimationFromCutomIndex(CQhGK5rEx1, 48);
		sq_Rewind(CQhGK5rEx1.getCurrentAnimation());
		sq_SetfRotateAngle(CQhGK5rEx1.getCurrentAnimation(), CQXrBj99);
		local CQ9YtwZ = sq_AddDrawOnlyAniFromParent(CQhGK5rEx1, "character/demoniclancer/effect/animation/servantlance/servantlanceshooteffect_00.ani", 0 ,0 ,0);
		CQ9YtwZ.setCustomRotate(true, CQXrBj99);
        break;
    case 23:
		CQhGK5rEx1.setCurrentAnimation(null);
        break;
    case 10:
		local CQKdg3Wi = sq_GetVectorData(CQ3w3y22R, 0);
		local CQB2PBhzc33 = "passiveobject/changqing_751675335_new/demoniclancer/animation/servantlance/servantlance" + CQKdg3Wi.tostring() + "shootobject_00.ani";
		local CQvKxgNX = CQhGK5rEx1.getVar().GetAnimationMap("10", CQB2PBhzc33);
		CQhGK5rEx1.setCurrentAnimation(CQvKxgNX);
		CQhGK5rEx1.setCustomRotate(true, CQhGK5rEx1.getVar("info").getFloat(0));
		CQhGK5rEx1.sq_SetMoveParticle( "particle/serverntlanceshoot.ptl", 0.0, sq_ToDegree(CQhGK5rEx1.getVar("info").getFloat(0)));
        break;
    case 12:
		
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SERVERNTLANCE, po_setState_ServerntLance);


function po_procAppend_ServerntLance(CQDOZmPI2p)
{
    local CQRtzsw = CQDOZmPI2p.getState();
    switch(CQRtzsw)
    {
    case 20:
    case 21:
    case 22:
    case 23:
		local CQibZCj5L = CQDOZmPI2p.getParent();
		CQibZCj5L = sq_GetCNRDObjectToSQRCharacter(CQibZCj5L);
		if(!CQibZCj5L)
		{
			if(CQDOZmPI2p.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQDOZmPI2p);
			return;
		}
		local CQ1hwdGKhiJ = CQDOZmPI2p.getVar("pos").get_vector(0);	
		local CQU45nyp = 90;								
		
		if(CQDOZmPI2p.getDirection() != CQibZCj5L.getDirection())
			CQDOZmPI2p.setDirection(CQibZCj5L.getDirection());
		if(CQDOZmPI2p.getVar("TimeStart").getBool(0))			
		{
			local CQHZEEcj6Y = CQDOZmPI2p.getVar("Time").get_vector(0);	
			local CQjPjL6 = sq_GetObjectTime(CQDOZmPI2p) - CQHZEEcj6Y;	
			
			local CQEyH8JGB = sq_GetUniformVelocity(CQDOZmPI2p.getVar("ChrPos").get_vector(0) , CQDOZmPI2p.getVar("ChrPos").get_vector(1), CQjPjL6, 100);
			local CQ4njYinzxE = sq_GetUniformVelocity(CQDOZmPI2p.getVar("ChrPos").get_vector(2) , CQDOZmPI2p.getVar("ChrPos").get_vector(3), CQjPjL6, 100);
			local CQ5Oi3l = sq_GetUniformVelocity(CQDOZmPI2p.getVar("ChrPos").get_vector(4) , CQDOZmPI2p.getVar("ChrPos").get_vector(5), CQjPjL6, 100);
			sq_setCurrentAxisPos(CQDOZmPI2p, 0, CQEyH8JGB);
			sq_setCurrentAxisPos(CQDOZmPI2p, 1, CQ4njYinzxE);
			sq_setCurrentAxisPos(CQDOZmPI2p, 2, CQ5Oi3l);
		}
		
		if(CQRtzsw == 23)
		{
			if(CQibZCj5L.getState() != STATE_PENETRATEHEAD && CQibZCj5L.getState() != STATE_DRAGONSLAYER && CQibZCj5L.getState() != STATE_DEATHCHARGE)
				if(CQDOZmPI2p.isMyControlObject()) 
					CQDOZmPI2p.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
		}
		break;
	case 10:
		break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SERVERNTLANCE, po_procAppend_ServerntLance);


function po_onEndCurrentAni_ServerntLance(CQlqxp3N3xS)
{
    local CQybLJyvl = CQlqxp3N3xS.getState();
    switch(CQybLJyvl)
    {
    case 12:
        if(CQlqxp3N3xS.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQlqxp3N3xS);
        break;
    default:
        if(CQlqxp3N3xS.isMyControlObject())
            CQlqxp3N3xS.addSetStatePacket(CQybLJyvl + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SERVERNTLANCE, po_onEndCurrentAni_ServerntLance);



function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_thief_vanishingillusion")
	appendage.sq_AddFunctionName("proc", "proc_appendage_thief_vanishingillusion")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_thief_vanishingillusion")
}



function sq_AddEffect(appendage)
{

}



function onStart_appendage_thief_vanishingillusion(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local parentObj = sq_GetCNRDObjectToActiveObject(parentObj);
	if(!sourceObj || !parentObj || parentObj.isDead())
	{
		appendage.setValid(false);
		return;
	}
}



function proc_appendage_thief_vanishingillusion(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local parentObj = sq_GetCNRDObjectToActiveObject(parentObj);
	if(!sourceObj || !parentObj || parentObj.isDead())
	{
		appendage.setValid(false);
		return;
	}
	local sqrChr = sq_GetCNRDObjectToSQRCharacter(sourceObj);
	local illusion_type={[0]=CUSTOM_ANI_VANISHINGILLUSION_TYPEB_00,[1]=CUSTOM_ANI_VANISHINGILLUSION_TYPEA_00,[2]=CUSTOM_ANI_VANISHINGILLUSION_TYPEC_00};
	if (parentObj.isObjectType(OBJECTTYPE_ACTIVE) && (!sq_IsHoldable(sourceObj, parentObj) || !sq_IsGrabable(sourceObj, parentObj) || sq_IsFixture(parentObj)) && !appendage.getVar("catchSet").getBool(0)){
		for(local i=0;i<sqrChr.getVar("illusionXPos").size_vector(); i++){
			local posX=sqrChr.getVar("illusionXPos").get_vector(i);
			local posY=sqrChr.getVar("illusionYPos").get_vector(i);
			local distance = sq_GetDistance( sq_GetXPos(parentObj), sq_GetYPos(parentObj), posX, posY, true);
			if(distance<100)
				break;
			else if(i==sqrChr.getVar("illusionXPos").size_vector()-1){
				appendage.getVar("needCatchSet").setBool(0,true);
			}
		}
		if(appendage.getVar("needCatchSet").getBool(0)){
			local rand = sqrChr.getVar("illusionType").getInt(0);
			sqrChr.getVar("illusionType").setInt(0,(rand+1)%3);
			
			sqrChr.sq_StartWrite();
			sqrChr.sq_WriteDword(1);
			sqrChr.sq_WriteDword(11); 
			sqrChr.sq_WriteDword(11);
			sqrChr.sq_WriteDword(illusion_type[rand]);
			sqrChr.sq_WriteDword(sqrChr.getVar("aniSpeed").get_vector(0));
			sq_SendCreatePassiveObjectPacketPos(sqrChr, 24346, 0, sq_GetXPos(parentObj), sq_GetYPos(parentObj), sq_GetZPos(parentObj));
			
			sqrChr.getVar("illusionXPos").push_vector(sq_GetXPos(parentObj));
			sqrChr.getVar("illusionYPos").push_vector(sq_GetYPos(parentObj));
			appendage.getVar("catchSet").setBool(0,true);
		}
	}
	
	local subState = sqrChr.getSkillSubState();
	if (subState == 2) {
		if (sq_GetCurrentFrameIndex(sqrChr) >= 1) appendage.setValid(false);
	} else if (sqrChr.getState() != STATE_THIEF_VANISHINGILLUSION) {
		appendage.setValid(false);
	}
}



function onEnd_appendage_thief_vanishingillusion(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local parentObj = sq_GetCNRDObjectToActiveObject(parentObj);
	if(!sourceObj || !parentObj || parentObj.isDead())
	{
		appendage.setValid(false);
		return;
	}
}


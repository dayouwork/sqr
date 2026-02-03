
function checkExecutableSkill_QuickPunto(CQbcnYKsw3)
{
	if(!CQbcnYKsw3) return false;

	local CQDfMio = CQbcnYKsw3.sq_IsUseSkill(SKILL_QUICKPUNTO);
	if(CQDfMio) {		
		CQbcnYKsw3.sq_AddSetStatePacket(STATE_QUICKPUNTO , STATE_PRIORITY_USER, false);
		return true;
	}	
	return false;

}

function checkCommandEnable_QuickPunto(CQR1uJvk)
{
	if(!CQR1uJvk) return false;

	return true;
}

function onSetState_QuickPunto(CQiJM58JsM, CQ1syxI, CQUrdyqUt, CQHYANg1ZBB)
{	
	if(!CQiJM58JsM) return;
	CQiJM58JsM.sq_StopMove();
	CQiJM58JsM.sq_PlaySound("DL_QUICKPUNTO");
	CQiJM58JsM.sq_SetCurrentAnimation(ANI_9_QUICKPUNTO_BODY);
	CQiJM58JsM.sq_SetCurrentAttackInfo(ATK_9_QUICKPUNTO);
	local CQ4RchNF = CQiJM58JsM.sq_GetBonusRateWithPassive(SKILL_QUICKPUNTO, STATE_QUICKPUNTO, 0, 1.0);
	CQiJM58JsM.sq_SetCurrentAttackBonusRate(CQ4RchNF);
	
	if(CQiJM58JsM.isMyControlObject())
		CQiJM58JsM.getVar("QuickPuntoCreate").setBool(0, false);
	CQiJM58JsM.getVar("DemonicLancerSpeedRate").setFloat(0, 100.0);
	
	CQiJM58JsM.getVar("MirageInfo").clear_vector();
	CQiJM58JsM.getVar("MirageInfo").push_vector(CQ4RchNF);
	CQiJM58JsM.getVar("MirageInfo").push_vector(0);
	
	DemonicLancerSetStaticSpeed(CQiJM58JsM);
	CQiJM58JsM.getVar("DemonicLancerDamagers").clear_obj_vector();
}

function onEndCurrentAni_QuickPunto(CQQgCqP)
{
	if(!CQQgCqP) return;
	
	CQQgCqP.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onAttack_QuickPunto(CQL3eIwR7, CQlLXV4Bpzg, CQIOefGA, CQ7t6UyYx5)
{
	if(!CQL3eIwR7) return;
	CQL3eIwR7.getVar("DemonicLancerDamagers").push_obj_vector(CQlLXV4Bpzg);
}

function onProcCon_QuickPunto(CQrbsax)
{
	if(!CQrbsax) return;
	
	ForceUse_DemonicLancerMirage(CQrbsax);	
	if(sq_GetSkillLevel(CQrbsax, SKILL_FORMLESSSPEARMAN) > 0)
	{
		local CQCjkZ5Pf = sq_GetCurrentFrameIndex(CQrbsax); 
		if(CQCjkZ5Pf > 2 && !CQrbsax.getVar("QuickPuntoCreate").getBool(0) && sq_GetSkillLevel(CQrbsax, SKILL_FORMLESSSPEARMAN) > 0)
		{
			local CQc5J9Hrr3R = (CQrbsax.sq_GetBonusRateWithPassive(SKILL_QUICKPUNTO, STATE_QUICKPUNTO, 0, 1.0)*CQrbsax.sq_GetLevelData(SKILL_FORMLESSSPEARMAN, 0, sq_GetSkillLevel(CQrbsax, SKILL_FORMLESSSPEARMAN))*0.01).tointeger();
			CQrbsax.getVar("QuickPuntoCreate").setBool(0, true);
			CQrbsax.sq_StartWrite();
			CQrbsax.sq_WriteDword(SKILL_QUICKPUNTO);
			CQrbsax.sq_WriteDword(0);
			CQrbsax.sq_WriteDword(0);
			CQrbsax.sq_WriteDword(0);
			CQrbsax.sq_WriteDword(CQc5J9Hrr3R);		
			CQrbsax.sq_WriteDword(1);			
			CQrbsax.sq_WriteFloat(CQrbsax.getVar("DemonicLancerSpeedRate").getFloat(0)); 	
			CQrbsax.sq_SendCreatePassiveObjectPacket(24384, 0, 30, -1, 0); 
		}
		
		ForceUse_DemonicLancer(CQrbsax, SKILL_TWINPUNTO, [0], STATE_TWINPUNTO);			
	}
}



function po_setCustomData_QuickPunto(CQAXmbUl, CQdA2ofZbF)
{
	local CQyumKC = CQdA2ofZbF.readDword();			
	local CQNU16sqk = CQdA2ofZbF.readDword();		
	local CQbkicm4iS1 = CQdA2ofZbF.readDword();			
	
	local CQF6RuRJ = CQAXmbUl.getTopCharacter();
	CQF6RuRJ = sq_GetCNRDObjectToCharacter(CQF6RuRJ);
	if(!CQF6RuRJ) 
	{
		if(CQAXmbUl.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQAXmbUl);
		return;
	}
	
	local CQgCDGSpQc = sq_GetCustomAttackInfo(CQAXmbUl, 55);
	sq_SetCurrentAttackBonusRate(CQgCDGSpQc, CQdA2ofZbF.readDword());
	sq_SetCurrentAttackInfo(CQAXmbUl, CQgCDGSpQc);
	
	CQAXmbUl.getVar().push_vector(CQdA2ofZbF.readDword());	
	local CQoSY4r = CQdA2ofZbF.readFloat();				
	CQAXmbUl.getVar().setFloat(0, CQoSY4r);					
	
	if(!CQAXmbUl.getVar().get_vector(0) == 0)
	{
		for(local CQ2iVzT1c = 0; CQ2iVzT1c < CQF6RuRJ.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQ2iVzT1c++)
		{
			local CQmmWW2FszG = CQF6RuRJ.getVar("DemonicLancerDamagers").get_obj_vector(CQ2iVzT1c);
			CQmmWW2FszG = sq_GetCNRDObjectToCollisionObject(CQmmWW2FszG);
			if(!CQmmWW2FszG) continue;
			sq_AddHitObject(CQAXmbUl, CQmmWW2FszG);
			CQF6RuRJ.getVar("DemonicLancerDamagers").remove_obj_vector(CQmmWW2FszG);
		}
	}
	
	if(CQAXmbUl.isMyControlObject())
	{
		local CQJqVDFb = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQJqVDFb);
		sq_IntVectorPush(CQJqVDFb, CQbkicm4iS1);
		CQAXmbUl.addSetStatePacket(10, CQJqVDFb, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_QUICKPUNTO, po_setCustomData_QuickPunto);


function po_setState_QuickPunto(CQ5lW2t, CQw97k8DL, CQZNIeLtnE4)
{
	local CQzGlPpc = CQ5lW2t.getTopCharacter();
	if(!CQzGlPpc) 
	{
		if(CQ5lW2t.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQ5lW2t);
		return;
	}
	
    switch(CQw97k8DL)
    {
    case 10:
		DemonicLancerPassiveObjectSetAlpha(CQ5lW2t, CQZNIeLtnE4, CQzGlPpc, ANI_9_QUICKPUNTO_BODY + 126);
		
        break;
    case 11:
		if(CQ5lW2t.getVar().get_vector(0) == 0)
			sq_AddDrawOnlyAniFromParent(CQ5lW2t, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQ5lW2t.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQ5lW2t);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_QUICKPUNTO, po_setState_QuickPunto);


function po_onEndCurrentAni_QuickPunto(CQOELNbV6U)
{
	if(CQOELNbV6U.isMyControlObject())
		CQOELNbV6U.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_QUICKPUNTO, po_onEndCurrentAni_QuickPunto);


function checkExecutableSkill_FlowerOfPurification(CQmQXHOJdQ)
{
	if (!CQmQXHOJdQ) return false;
	if(!IsOnDepravitySevenSins(CQmQXHOJdQ))
		return false;
	
	local CQJzw5QpeJen = CQmQXHOJdQ.sq_IsUseSkill(SKILL_FLOWEROFPURIFICATION);
	
	if (CQJzw5QpeJen)
	{
		CQmQXHOJdQ.sq_IntVectClear();
		CQmQXHOJdQ.sq_IntVectPush(0);
		CQmQXHOJdQ.sq_AddSetStatePacket(STATE_FLOWEROFPURIFICATION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_FlowerOfPurification(CQ59Zx3h2h4)
{
	if (!CQ59Zx3h2h4) return false;
	if(!IsOnDepravitySevenSins(CQ59Zx3h2h4))
		return false;
	return true;
}

function onSetState_FlowerOfPurification(CQwNwtF1, CQZG5FtoOG, CQzEahzbjRAJ, CQOejq4fy)
{
	if(!CQwNwtF1) return;
	local CQ8cHIGDXDK = CQwNwtF1.sq_GetVectorData(CQzEahzbjRAJ, 0);
	CQwNwtF1.setSkillSubState(CQ8cHIGDXDK);
	local CQWfUVnt = sq_GetSkillLevel(CQwNwtF1, SKILL_FLOWEROFPURIFICATION);

	switch(CQ8cHIGDXDK)
	{
	case 0:
		CQwNwtF1.sq_StopMove();
		CQwNwtF1.setCurrentAnimation(CQwNwtF1.getVar().GetAnimationMap("delightflower_castbody", "character/priest/atanimation/delightflower_castbody.ani"));

		CQwNwtF1.getVar("FlowerOfPurificationDamager").clear_obj_vector();
		CQwNwtF1.getVar("FlowerOfPurificationGrab").setBool(0, false);		
		
		local CQV11fdcDW = CQwNwtF1.getVar("flashobj");
		local CQYJUUXVzPtz = sq_flashScreen(CQwNwtF1, 250,10000,240,200, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);
		CQV11fdcDW.setObject(0,CQYJUUXVzPtz);
		
		if(CQwNwtF1.isMyControlObject())
		{
			CQwNwtF1.sq_StartWrite();
			CQwNwtF1.sq_WriteDword(SKILL_FLOWEROFPURIFICATION);
			CQwNwtF1.sq_WriteDword(1);
			CQwNwtF1.sq_WriteDword(CQwNwtF1.sq_GetBonusRateWithPassive(SKILL_FLOWEROFPURIFICATION, STATE_FLOWEROFPURIFICATION, 0,1.0));
			CQwNwtF1.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		break;
	case 1:
		CQwNwtF1.setCurrentAnimation(null);
		break;
	}
}

function onEndCurrentAni_FlowerOfPurification(CQSsMEaOE)
{
	if(!CQSsMEaOE) return;
	if(!CQSsMEaOE.isMyControlObject()) return;
	CQSsMEaOE.sq_IntVectClear();
	CQSsMEaOE.sq_IntVectPush(1);
	CQSsMEaOE.sq_AddSetStatePacket(STATE_FLOWEROFPURIFICATION, STATE_PRIORITY_IGNORE_FORCE, true);
}

function onChangeSkillEffect_FlowerOfPurification(CQfruZUeMes, CQuYf9f7, CQMRSvAZK5)
{
	if(!CQfruZUeMes) return;
	if(CQuYf9f7 != SKILL_FLOWEROFPURIFICATION) return;
	local CQngcoeagQYi = CQMRSvAZK5.readDword();
	
}

function onEndState_FlowerOfPurification(CQG3CKkTP, CQhLr6145hw)
{
	if(!CQG3CKkTP) return;
	if(CQhLr6145hw != STATE_FLOWEROFPURIFICATION)
	{
		local CQpOCcDE = CQG3CKkTP.getVar("FlowerOfPurificationHit").get_obj_vector(0);
		CQpOCcDE = sq_GetCNRDObjectToCollisionObject(CQpOCcDE);
		if(CQpOCcDE)
			CQpOCcDE.sendDestroyPacket(true);
		CQG3CKkTP.getVar("FlowerOfPurificationHit").clear_obj_vector();
		
		destroyObjectByVar(CQG3CKkTP, "FlowerOfPurificationBack");
		local CQ3truWmCG = CQG3CKkTP.getVar("flashobj").getObject(0);
		if(CQ3truWmCG)
		{
			local CQqn6G7hTRdZ = sq_GetCNRDObjectToFlashScreen(CQ3truWmCG);
			if(CQqn6G7hTRdZ)
				CQqn6G7hTRdZ.fadeOut();
		}
		
		local CQsjs4KGF = "character/atpriest/_4temptress/depravitysevensins/ap_depravitysevensins.nut";
		local CQ65Tloi =  CNSquirrelAppendage.sq_GetAppendage(CQG3CKkTP, CQsjs4KGF);
		if(!CQ65Tloi) return;
		local CQeXKWvbwd = CQ65Tloi.getVar("cooltime").getInt(0);
		local CQXAqD8M1Wne = sq_CreateChangeStatus(49, true, -CQeXKWvbwd.tofloat() , 30000);
		CQXAqD8M1Wne.sq_Append(CQG3CKkTP,CQG3CKkTP);
	}
}

function onProcCon_FlowerOfPurification(CQxuJ1LSY)
{
	if(!CQxuJ1LSY) return;
	
}



function po_setCustomData_FlowerOfPurification(CQPUmkqtI7W, CQ9k2egd)
{
	local CQt6oPNCyL = CQ9k2egd.readDword();
    local CQBCgNPO5kgD = sq_GetCustomAttackInfo(CQPUmkqtI7W, 101);
    sq_SetCurrentAttackBonusRate(CQBCgNPO5kgD, CQ9k2egd.readDword());
    sq_SetCurrentAttackInfo(CQPUmkqtI7W, CQBCgNPO5kgD);
	
	local CQvSDgwxU = CQPUmkqtI7W.getTopCharacter();
	if(!CQvSDgwxU)
	{
		if(CQPUmkqtI7W.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQPUmkqtI7W);
		return;
	}
	
	if(CQt6oPNCyL == 0)
	{
		setCurrentAnimationFromCutomIndex(CQPUmkqtI7W, 150);
		local CQDivqj6SJc = CQ9k2egd.readBool();
		CQPUmkqtI7W.getVar("Grab").setBool(0, CQDivqj6SJc);
		sq_SetCurrentPos(CQvSDgwxU, CQPUmkqtI7W.getXPos(), CQPUmkqtI7W.getYPos(), 0);
		
		if(CQDivqj6SJc)
		{
			sq_AddDrawOnlyAniFromParent(CQPUmkqtI7W, "passiveobject/changqing_751675335_new/atpriest/animation/atdepravitysevensins/delightflower_flower_body_a01.ani", 0 , 0, 0);
			sq_AddDrawOnlyAniFromParent(CQPUmkqtI7W, "passiveobject/changqing_751675335_new/atpriest/animation/atdepravitysevensins/delightflower_flower_body_a03.ani", 0 , 1, 0);
			sq_AddDrawOnlyAniFromParent(CQPUmkqtI7W, "passiveobject/changqing_751675335_new/atpriest/animation/atdepravitysevensins/delightflower_flower_body_a02.ani", 0 , 0, 0);
		}
		else
		{
			sq_AddDrawOnlyAniFromParent(CQPUmkqtI7W, "passiveobject/changqing_751675335_new/atpriest/animation/atdepravitysevensins/delightflower_flower_body_b01.ani", 0 , 0, 0);
			sq_AddDrawOnlyAniFromParent(CQPUmkqtI7W, "passiveobject/changqing_751675335_new/atpriest/animation/atdepravitysevensins/delightflower_flower_body_b02.ani", 0 , 1, 0);
		}
	}
	else if(CQt6oPNCyL == 1)
	{
		CQvSDgwxU.getVar("FlowerOfPurificationHit").clear_obj_vector();
		CQvSDgwxU.getVar("FlowerOfPurificationHit").push_obj_vector(CQPUmkqtI7W);
	}
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_FLOWEROFPURIFICATION, po_setCustomData_FlowerOfPurification);


function po_onKeyFrameFlag_FlowerOfPurification(CQRmBIGL, CQiqvCywpU)
{
	local CQ1lVfxkNG25 = CQRmBIGL.getTopCharacter();
	local CQU9WU5Ke = CQRmBIGL.getVar("Grab").getBool(0);
	switch(CQiqvCywpU)
	{
	case 403:	
		if(!CQ1lVfxkNG25) return true;
		for(local CQGN8EHEJy = 0 ; CQGN8EHEJy < CQ1lVfxkNG25.getVar("FlowerOfPurificationDamager").get_obj_vector_size(); CQGN8EHEJy++)
		{
			local CQhGOZumRSIE = CQ1lVfxkNG25.getVar("FlowerOfPurificationDamager").get_obj_vector(CQGN8EHEJy);
			CQhGOZumRSIE = sq_GetCNRDObjectToActiveObject(CQhGOZumRSIE);
			if(!CQhGOZumRSIE) continue;
			if(!sq_IsGrabable(CQRmBIGL, CQhGOZumRSIE)) continue;
			sq_SetCurrentPos(CQhGOZumRSIE, CQRmBIGL.getXPos(), CQRmBIGL.getYPos() - 1, 120);
		}
		CQRmBIGL.sq_PlaySound(CQU9WU5Ke ? "PW_DSEVENSINS_DM_02":"PW_DSEVENSINS_DM_03");
		return true;
	case 416:	
		local CQpEz9f2O = "passiveobject/changqing_751675335_new/atpriest/animation/atdepravitysevensins/delightflower_flower_flarebg03.ani";
		local CQ3wLvCG4WH = CQRmBIGL.getObjectManager();
		local CQqxQosi = CQ3wLvCG4WH.getFieldXPos(CQRmBIGL.getDirection() == 0 ? 400:400, ENUM_DRAWLAYER_NORMAL);
		local CQsdLJmRX7Vk = CQ3wLvCG4WH.getFieldYPos(300, 0, ENUM_DRAWLAYER_NORMAL);
		CreatePooledObjectAni_ATPriest(CQRmBIGL, CQpEz9f2O, 6, CQqxQosi, CQsdLJmRX7Vk, 0, CQRmBIGL.getDirection(), false, 1.4, 1.4, false);
		
		if(!CQ1lVfxkNG25) return true;
		local CQ6MQ6RNk = CQ1lVfxkNG25.getVar("FlowerOfPurificationHit").get_obj_vector(0);
		CQ6MQ6RNk = sq_GetCNRDObjectToCollisionObject(CQ6MQ6RNk);
		if(CQ6MQ6RNk)
			CQ6MQ6RNk.sendDestroyPacket(true);
		return true;
	case 425:	
		CQRmBIGL.sq_PlaySound("DSEVENSINS_EXP");
		if(!CQRmBIGL.isMyControlObject()) return true;
		sq_flashScreen(CQRmBIGL,0, 0, 240, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_DODGE, ENUM_DRAWLAYER_CLOSEBACK);
		sq_SetMyShake(CQRmBIGL, 10, 320);
		return true;
	case 428:	
		local CQ1lVfxkNG25 = CQRmBIGL.getTopCharacter();
		if(!CQ1lVfxkNG25) return true;
		if(CQRmBIGL.isMyControlObject())		
		{
			local CQXapyrY = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQXapyrY);
			CQ1lVfxkNG25.addSetStatePacket(0, CQXapyrY, STATE_PRIORITY_AUTO, false, "");
		}
		return true;
	case 429:	
		if(!CQRmBIGL.isMyControlObject()) return true;
		sq_SetMyShake(CQRmBIGL, 1, 240);
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_FLOWEROFPURIFICATION,po_onKeyFrameFlag_FlowerOfPurification);


function po_onEndCurrentAni_FlowerOfPurification(CQxehGT9Qq)
{
    if(CQxehGT9Qq.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQxehGT9Qq);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_FLOWEROFPURIFICATION, po_onEndCurrentAni_FlowerOfPurification);

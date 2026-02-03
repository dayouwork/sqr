
function onChangeSkillEffect_ATPriest(obj, skillIndex, reciveData)			
{
    if(!obj) return;
	
	onChangeSkillEffect_ATPriestEx(obj, skillIndex, reciveData);
	
	onChangeSkillEffect_AllGrowJob(obj, skillIndex, reciveData);
}

function procSkill_ATPriest(obj)
{
    if(!obj) return;
	procSkill_ATPriestEx(obj);
	
 	if (sq_getGrowType(obj) == 1)
		balancePhy_MagAttackInfo(obj);
		
    return;
}

function reset_ATPriest(obj)
{
	if(!obj) return;		
	
	if(sq_IsMyCharacter(obj))
	{
		local loadSlot = obj.sq_GetSkillLoad(SKILL_BLESSOFANGEL);
		 if(loadSlot)
			obj.sq_RemoveSkillLoad(SKILL_BLESSOFANGEL);
	
		local loadSlot = obj.sq_GetSkillLoad(SKILL_HOLYFLAME);
		 if(loadSlot)
			obj.sq_RemoveSkillLoad(SKILL_HOLYFLAME);
	}
	
	if(sq_getGrowType(obj) == 4)	
	{
		obj.setThrowObjectZDistance(85);
		obj.setThrowObjectXDistance(40);
		
		obj.sq_SetSoundTagCreatureCommand("PW_CMDPET");
		obj.sq_SetSoundTagLackMp("R_PW_NOMANA");
		obj.sq_SetSoundTagCoolTime("R_PW_COOLTIME");
		obj.sq_SetSoundTagDie("PW_DIE");
		obj.sq_SetSoundTagBackStepStart("PW_BACK");
		obj.sq_SetSoundTagThrowItem("R_PW_THROW");
	}
}

function onStartDungeon_ATPriest(obj)
{
	if(!obj) return;
	
	if(obj.isMyControlObject())
	{
		local object = obj.getVar("RosaryPassive").get_obj_vector(0);
		object = sq_GetCNRDObjectToCollisionObject(object);
		if(object)
		{
			
		}
	}
	
	foreach(skillId, pathArr in PRESKILLANILOADINFO_CHANGQING_ATPRIEST)
	{
		if(sq_GetSkillLevel(obj, skillId) < 1) continue;
		foreach(path in pathArr)
			createAnimationPooledObject(obj, path, true, -1000000, -1000000, -1000000);
	}
	onStartDungeon_AllGrowJob(obj);
}

function onStartMap_ATPriest(obj)
{
	if(!obj) return;
	
	if(obj.isMyControlObject())
	{
		local object = obj.getVar("RosaryPassive").get_obj_vector(0);
		object = sq_GetCNRDObjectToCollisionObject(object);
		if(object)
			object.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/atpriest/_3miko/talismanofsoulsteal/ap_talismanofsoulsteal.nut");
	
	return;
}


function startSkillCoolTime_ATPriest(obj, skillIndex, skillLevel, currentCoolTime)
{
	local newCoolTime = -1;
	if(sq_GetSkillLevel(obj, SKILL_MALLEUSMALEFICARUM) > 0)
	{
		local dRate = sq_GetLevelData(obj, SKILL_MALLEUSMALEFICARUM, 2, sq_GetSkillLevel(obj, SKILL_MALLEUSMALEFICARUM))*0.001;
		if(skillIndex == SKILL_ESSENCEOFPHLEGE || skillIndex == SKILL_HOLYFLAME)
			newCoolTime = currentCoolTime - currentCoolTime*dRate;
	}
	return newCoolTime.tointeger();
}


function getDamageRate_ATPriest(obj) 
{
	local addRate = 0.0;
	
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atpriest/_3miko/prayfororacle/ap_prayfororacle.nut"))
	{
		addRate += CNSquirrelAppendage.sq_GetAppendage(obj,"character/atpriest/_3miko/prayfororacle/ap_prayfororacle.nut").getVar("info").get_vector(1)*0.001;
	}
	
	
	if(sq_getJob(obj) != 6) return;		
	
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atpriest/_1crusader/blessofcourage/ap_blessofcourage.nut"))
	{
		addRate += CNSquirrelAppendage.sq_GetAppendage(obj,"character/atpriest/_1crusader/blessofcourage/ap_blessofcourage.nut").getVar("info").get_vector(6)*0.001;
	}
	
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensins_idle.nut"))
	{
		addRate += CNSquirrelAppendage.sq_GetAppendage(obj,"character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensins_idle.nut").getVar("info").get_vector(7)*0.01;
	}
	
	local LV_POWEROFTHEDRAGON = sq_GetSkillLevel(obj, SKILL_POWEROFTHEDRAGON);		
	if(LV_POWEROFTHEDRAGON > 0)
		addRate += sq_GetLevelData(obj, SKILL_POWEROFTHEDRAGON, 0, LV_POWEROFTHEDRAGON)/1000.0;
	
	local LV_CRUSADE = sq_GetSkillLevel(obj, SKILL_CRUSADE);						
	if(LV_CRUSADE > 0)
		addRate += sq_GetLevelData(obj, SKILL_CRUSADE, 6, LV_CRUSADE)/1000.0;
	
	local LV_MalleusMaleficarum = sq_GetSkillLevel(obj, SKILL_MALLEUSMALEFICARUM);	
	if(LV_MalleusMaleficarum > 0)
		addRate += sq_GetLevelData(obj, SKILL_MALLEUSMALEFICARUM, 0, LV_MalleusMaleficarum)/1000.0;
	
	local LV_BodyPressedSin = sq_GetSkillLevel(obj, SKILL_BODYPRESSEDSIN);	
	if(LV_BodyPressedSin > 0)
		addRate += sq_GetLevelData(obj, SKILL_BODYPRESSEDSIN, 2, LV_BodyPressedSin)/1000.0;
	
	local LV_FirstPrana = sq_GetSkillLevel(obj, SKILL_FIRSTPRANA);	
	if(LV_FirstPrana > 0)
		addRate += sq_GetLevelData(obj, SKILL_FIRSTPRANA, 0, LV_FirstPrana)/1000.0;
	
	return addRate;
}

function getDashAttackSlideStopFrame_ATPriest(obj)
{
	if(!obj) return null;
	local index = -1;
	index = 7;
	
	return index;
}

function getAttackCancelStartFrameSize_ATPriest(obj)
{
	if(!obj) return null;
	local frmSize = 2;
	return frmSize;
}

function getAttackCancelStartFrame_ATPriest(obj, index)
{
	if(!obj) return null;
	local frm = 0;
	
	if(sq_GetSkillLevel(obj, SKILL_BODYPRESSEDSIN) > 0)	
	{
		switch(index)
		{
		case 0:
			frm = 5;
			break;
		case 1:
			frm = 4;
			break;
		case 2:
			frm = 5;
			break;
		}
	}
	else
	{
		switch(index)
		{
		case 0:
			frm = 3;
			break;
		case 1:
			frm = 5;
			break;
		case 2:
			frm = 6;
			break;
		}
	}
	return frm;
}


function getStayAni_ATPriest(obj)
{
	if(!obj) return null;
	local sq_var = obj.getVar();
	local ani = obj.sq_GetStayAni();
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_stay", "character/priest/atanimation/demonization_stay.ani");
	else
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_STAYHOLYFLAME);
	}
	return ani;
}

function getRestAni_ATPriest(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = obj.sq_GetRestAni();
	if(IsOnDepravitySevenSins(obj))
	{
		ani = obj.getVar().GetAnimationMap("demonization_stay", "character/priest/atanimation/demonization_stay.ani");
		return ani;
	}
	
	local growJob = sq_getGrowType(obj);
	switch(growJob)
	{
	case 1:
		ani = obj.sq_GetCustomAni(ANI_6_ATCRUSADER1ST_BODY);
		break;
	case 2:
		ani = obj.sq_GetCustomAni(IsOnHolyFlame(obj) ? ANI_6_INQUISTOR_BODYHOLYFLAME:ANI_6_INQUISTOR_BODY);
		break;
	case 3:
		
		break;
	case 4:
		ani = obj.sq_GetCustomAni(ANI_6_TEMPTRESS_REST);
		break;
	}
	
	return ani;
}

function getAttackAni_ATPriest(obj, index)
{
    if(!obj) return null;

    local sq_var = obj.getVar();
    local ani = obj.sq_GetAttackAni(index);
	
	if(IsOnDepravitySevenSins(obj))
	{
		switch(index)
		{
		case 0:
			ani = obj.getVar().GetAnimationMap("demonizationattack_basic_a_body", "character/priest/atanimation/demonizationattack_basic_a_body.ani");
			break;
		case 1:
			ani = obj.getVar().GetAnimationMap("demonizationattack_basic_b_body", "character/priest/atanimation/demonizationattack_basic_b_body.ani");
			break;
		case 2:
			ani = obj.getVar().GetAnimationMap("demonizationattack_basic_c_body", "character/priest/atanimation/demonizationattack_basic_c_body.ani");
			break;
		}
		return ani;
	}
	
	local scythemasteryLv = sq_GetSkillLevel(obj, SKILL_BODYPRESSEDSIN);
	local inquisitorLv = sq_GetSkillLevel(obj, SKILL_WILLOFINQUISITOR);
    local CrusadeLv = sq_GetSkillLevel(obj, SKILL_CRUSADE);
    if(CrusadeLv > 0)
    {
        switch(index)
        {
        case 0:
            ani = obj.sq_GetCustomAni(ANI_6_CRUSADEATTACK1_BODY);
            break;
        case 1:
            ani = obj.sq_GetCustomAni(ANI_6_CRUSADEATTACK2_BODY);
            break;
        case 2:
            ani = obj.sq_GetCustomAni(ANI_6_CRUSADEATTACK3_BODY);
            break;
        }
    }
    else if(inquisitorLv > 0)
    {
        ani = obj.sq_GetCustomAni(ANI_6_INQUISITOR_ATTACK1 + index);
    }
    else if(scythemasteryLv > 0)
	{
		switch(index)
		{
		case 0:
			ani = obj.sq_GetCustomAni(ANI_6_MISTRESS_ATTACK1);
			break;
		case 1:
			ani = obj.sq_GetCustomAni(ANI_6_MISTRESS_ATTACK2);
			break;
		case 2:
			ani = obj.sq_GetCustomAni(ANI_6_MISTRESS_ATTACK3);
			break;
		}
	}
	

    return ani;
}

function getMoveAni_ATPriest(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = null;

	ani = obj.sq_GetMoveAni();
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_move", "character/priest/atanimation/demonization_move.ani");
	else 
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_MOVEHOLYFLAME);
	}
	return ani;
}

function getSitAni_ATPriest(obj)
{
	if(!obj) return null;
	local sq_var = obj.getVar();
	local ani = null;
	ani = obj.sq_GetSitAni();
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_sit", "character/priest/atanimation/demonization_sit.ani");
	else 
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_SITHOLYFLAME);
	}
	return ani;
}

function getDamageAni_ATPriest(obj, index)
{
	if(!obj) return null;
	
	local sq_var = obj.getVar();
	local ani = null;

	ani = obj.sq_GetDamageAni(index);
	
	if(IsOnDepravitySevenSins(obj))
	{
		ani = obj.getVar().GetAnimationMap("demonization_damage" + (index+1).tostring(), "character/priest/atanimation/demonization_damage" +  (index+1).tostring() + ".ani");
	}
	else 
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_DAMAGE1HOLYFLAME + index);
	}
	return ani;
}

function getDownAni_ATPriest(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = null;

	ani = obj.sq_GetDownAni();
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_down", "character/priest/atanimation/demonization_down.ani");
	else 
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_DOWNHOLYFLAME);
	}
	return ani;
}

function getOverturnAni_ATPriest(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = null;

	ani = obj.sq_GetOverturnAni();

	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_move", "character/priest/atanimation/demonization_move.ani");
	else 
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_OVERTURNHOLYFLAME);
	}
	return ani;
}

function getJumpAni_ATPriest(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = null;

	ani = obj.sq_GetJumpAni();
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_jump", "character/priest/atanimation/demonization_jump.ani");
	else 
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_JUMPHOLYFLAME);
	}
	return ani;
}

function getJumpAttackAni_ATPriest(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = null;

	ani = obj.sq_GetJumpAttackAni();
	
	local CrusadeLv = sq_GetSkillLevel(obj, SKILL_CRUSADE);
	if(CrusadeLv > 0)
		ani = obj.sq_GetCustomAni(ANI_6_CRUSADEJUMPATTACK_BODY);
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonizationattack_jump_body", "character/priest/atanimation/demonizationattack_jump_body.ani");
	else 
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_JUMPATTACKHOLYFLAME);
	}
	return ani;
}

function getDashAni_ATPriest(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = null;

	ani = obj.sq_GetDashAni();
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_dash", "character/priest/atanimation/demonization_dash.ani");
	else 
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_DASHHOLYFLAME);
	}
	return ani;
}

function getDashAttackAni_ATPriest(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = obj.sq_GetDashAttackAni();
	local CrusadeLv = sq_GetSkillLevel(obj, SKILL_CRUSADE);
	if(CrusadeLv)
		ani = obj.sq_GetCustomAni(ANI_6_CRUSADEDASHATTACK_BODY);
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonizationattack_dash_body", "character/priest/atanimation/demonizationattack_dash_body.ani");
	else 
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_DASHATTACKHOLYFLAME);
	}
	return ani;
}

function getBuffAni_ATPriest(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = obj.sq_GetBuffAni();
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_buff", "character/priest/atanimation/demonization_buff.ani");
	
	return ani;
}

function getGetItemAni_ATPriest(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = null;

	ani = obj.sq_GetGetItemAni();
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_sit", "character/priest/atanimation/demonization_sit.ani");
	else 
	{
		if(IsOnHolyFlame(obj))
			ani = obj.sq_GetCustomAni(ANI_6_GETITEMHOLYFLAME);
	}
	return ani;
}

function getThrowShootAni_ATPriest(obj, index)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = null;
	
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_throw2", "character/priest/atanimation/demonization_throw2.ani");
	else 
		ani = obj.sq_GetThrowShootAni(index);
	return ani;
}

function getThrowChargeAni_ATPriest(obj, index)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = null;
	if(IsOnDepravitySevenSins(obj))
		ani = obj.getVar().GetAnimationMap("demonization_throw2", "character/priest/atanimation/demonization_throw2.ani");
	else
		ani = obj.sq_GetThrowChargeAni(index);
	return ani;
}







function po_setCustomData_FirstPrana(obj, receiveData)
{
	local attackInfo = sq_GetCustomAttackInfo(obj, 105);
	sq_SetCurrentAttackBonusRate(attackInfo, receiveData.readDword());
	sq_SetCurrentAttackInfo(obj, attackInfo);
	sq_ChangeDrawLayer(obj, 2);
	local Ani = obj.getVar().GetAnimationMap("1", "character/priest/effect/animation/atfirstprana/firstprana_floor.ani");
	local sizeRate = 100 / 100.0;
	Ani.setImageRateFromOriginal(sizeRate, sizeRate);
	Ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	sq_SetAttackBoundingBoxSizeRate(Ani, sizeRate, sizeRate, sizeRate);
	obj.setCurrentAnimation(Ani);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_FIRSTPRANA, po_setCustomData_FirstPrana);


function po_onEndCurrentAni_FirstPrana(obj)
{
    if(obj.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(obj);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_FIRSTPRANA, po_onEndCurrentAni_FirstPrana);


function po_setCustomData_BodyPressedSin(obj, receiveData)
{
    obj.getVar().push_vector(receiveData.readDword());	
	
	local Path = "character/priest/effect/animation/atbodypressedsin/atbodypressedsin_floor01.ani";
	local Ani = sq_CreateAnimation("",Path);
	sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_BOTTOM);
	obj.setCurrentAnimation(Ani);
	
	local topChr = obj.getTopCharacter();
	if(!topChr)
	{
		sq_SendDestroyPacketPassiveObject(obj);
		return;
	}
	topChr.getVar("BodyPressedSinPassive").clear_obj_vector();
	topChr.getVar("BodyPressedSinPassive").push_obj_vector(obj);
	obj.setMapFollowParent(topChr);
	obj.setMapFollowType(1);
	
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BODYPRESSEDSIN, po_setCustomData_BodyPressedSin);


function po_procAppend_BodyPressedSin(obj)
{
	local topChr = obj.getTopCharacter();
	if(!topChr)
	{
		sq_SendDestroyPacketPassiveObject(obj);
		return;
	}
    sq_setCurrentAxisPos(obj, 0, topChr.getXPos());
	sq_setCurrentAxisPos(obj, 1, topChr.getYPos());
	sq_setCurrentAxisPos(obj, 2, 0);
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BODYPRESSEDSIN, po_procAppend_BodyPressedSin);

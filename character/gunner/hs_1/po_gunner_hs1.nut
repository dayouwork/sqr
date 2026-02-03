function setCustomData_po_Gunner_HS1(obj, receiveData)
{
	if(!obj) return;
	local chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	local type = receiveData.readDword();
	obj.getVar("die").setBool(0, false);
	if(type <= 1)
	{
		local x = receiveData.readDword();
		local z = receiveData.readDword();
		obj.getVar().clear_vector();
		obj.getVar().push_vector(x);
		obj.getVar().push_vector(z);
		obj.getVar().push_vector(type);
		obj.setMapFollowParent(chr);
		obj.setMapFollowType(1);
		local pIntVec = sq_GetGlobalIntVector();
		sq_IntVectorClear(pIntVec);
		sq_IntVectorPush(pIntVec, 0);
		obj.addSetStatePacket(0, pIntVec, STATE_PRIORITY_AUTO, false, "");
		obj.getVar("ObjTime").clear_vector();
		obj.getVar("ObjTime").push_vector(0);
		obj.getVar("type").clear_vector();
		obj.getVar("type").push_vector(type);
		chr.getVar("HS_1_bool").setBool(type, false);
	}
	if(type == 21)
	{
		local attackBonusRate = receiveData.readDword();
		local addBonusRatebool = receiveData.readDword();
		obj.getVar("attackBonusRate").clear_vector();
		obj.getVar("attackBonusRate").push_vector(attackBonusRate);
		obj.getVar("attackBonusRate").push_vector(addBonusRatebool);
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(50);
		local pIntVec = sq_GetGlobalIntVector();
		local skillLevel = chr.sq_GetSkillLevel(123);
		local time = sq_GetLevelData(chr, 123, 1, skillLevel);
		local expsizerate = sq_GetIntData(chr, 123, 0);
		sq_setCurrentAxisPos(obj, 2, obj.getZPos() - 20 * expsizerate / 100);
		obj.getVar("time").clear_vector();
		obj.getVar("time").push_vector(time);
		obj.getVar("expsizerate").clear_vector();
		obj.getVar("expsizerate").push_vector(expsizerate);
		sq_IntVectorClear(pIntVec);
		obj.addSetStatePacket(21, pIntVec, STATE_PRIORITY_AUTO, false, "");
	}
	if(type == 124)
	{
		obj.setMapFollowParent(chr);
		obj.setMapFollowType(1);
		local substate = receiveData.readDword();
		obj.getVar("flag").clear_vector();
		obj.getVar("flag").push_vector(0);
		obj.getVar("expp").clear_vector();
		obj.getVar("expp").push_vector(receiveData.readDword());
		obj.getVar("expp").push_vector(receiveData.readDword());
		local pIntVec = sq_GetGlobalIntVector();
		sq_IntVectorClear(pIntVec);
		sq_IntVectorPush(pIntVec, substate);
		obj.addSetStatePacket(124, pIntVec, STATE_PRIORITY_AUTO, false, "");
	}
	if(type == 240)
	{
		obj.setMapFollowParent(chr);
		obj.setMapFollowType(1);
		local summoindex =  receiveData.readDword();
		local x = receiveData.readDword();
		local y = receiveData.readDword();
		if(summoindex == 84)
			sq_setCurrentAxisPos(obj, 2, sq_getRandom(100, 120));
		obj.getVar("summonumindex").clear_vector();
		obj.getVar("summonumindex").push_vector(summoindex);
		obj.getVar("summonumindex").push_vector(0);
		obj.getVar("pos").clear_vector();
		obj.getVar("pos").push_vector(x);
		obj.getVar("pos").push_vector(y);
		obj.getVar("expp").clear_vector();
		obj.getVar("expp").push_vector(receiveData.readDword());
		obj.getVar("expp").push_vector(receiveData.readDword());
		obj.getVar("flag").clear_vector();
		obj.getVar("flag").push_vector(0);
		local pIntVec = sq_GetGlobalIntVector();
		sq_IntVectorClear(pIntVec);
		sq_IntVectorPush(pIntVec, 0);
		obj.addSetStatePacket(240, pIntVec, STATE_PRIORITY_AUTO, false, "");
	}
	if(type == 123)
	{
		obj.getVar("num").clear_vector();
		obj.getVar("num").push_vector(receiveData.readDword());
		local pIntVec = sq_GetGlobalIntVector();
		sq_IntVectorClear(pIntVec);
		obj.addSetStatePacket(123, pIntVec, STATE_PRIORITY_AUTO, false, "");
	}
}

function setState_po_Gunner_HS1(obj, state, datas)
{
	if(!obj) return;
	local Chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	switch(state)
	{
		case 0:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			Chr.getVar("HS_1_bool").setBool(obj.getVar("type").get_vector(0), false);
			local ani = obj.getCustomAnimation(0);
			obj.setCurrentAnimation(ani);
			local objectani = "passiveobject/chang_qing_skill/gunner/animation/hs1/Hs-1_Loading.ani";
			RemoveAllAniEx(obj,"Face");
			local CreateAni = CreateAni_HS_1(obj,objectani,ENUM_DRAWLAYER_NORMAL,obj.getXPos(),obj.getYPos(),obj.getZPos(),false, false,true);
			obj.getVar("Face").clear_obj_vector();
			obj.getVar("Face").push_obj_vector(CreateAni);
			obj.setTimeEvent(0,1000,0,false);
			obj.getVar().push_ct_vector();
			local timer =  obj.getVar().get_ct_vector(0);
			timer.Reset();
			timer.Start(500,0);
			local CQ_Value_2dl = obj.getVar().get_vector(0);
			local posx = 200;
			if(CQ_Value_2dl == 70)
			posx = 60;
			local CQ_Value_JHQm = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), posx);
			obj.getVar("tarPos").clear_vector();
			obj.getVar("tarPos").push_vector(CQ_Value_JHQm);
			Chr.flushCommandEnable()
		break;
		case 10:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			Chr.getVar("HS_1_bool").setBool(obj.getVar("type").get_vector(0), true);
			local summoindex = sq_GetVectorData(datas, 0);
			local summolv = sq_GetVectorData(datas, 1);
			local num = sq_GetVectorData(datas, 2);
			obj.stopTimeEvent(0);
			local ani = obj.getCustomAnimation(0);
			obj.setCurrentAnimation(ani);
			local objectani = "passiveobject/chang_qing_skill/gunner/animation/hs1/hs-1_cast.ani";
			RemoveAllAniEx(obj,"Face");
			local CreateAni = CreateAni_HS_1(obj,objectani,ENUM_DRAWLAYER_NORMAL,obj.getXPos(),obj.getYPos(),obj.getZPos(),false, false,true);
			obj.getVar("Face").clear_obj_vector();
			obj.getVar("Face").push_obj_vector(CreateAni);
			obj.getVar().setBool(0,true);
			local ObjectTime = sq_GetObjectTime(obj);
			obj.getVar("ObjTime").clear_vector();
			obj.getVar("ObjTime").push_vector(ObjectTime);
			local frontobj = obj.getVar().get_vector(2);
			local posx = 80;
			if(summoindex == 60060 || summoindex == 60018|| summoindex == 60003) posx = 180;
			local endx = sq_GetDistancePos(Chr.getXPos(), obj.getDirection(), posx);
			local endz = 0;
			if(summoindex == 60018) endz = 150;
			obj.getVar("summo").clear_vector();
			obj.getVar("summo").push_vector(summoindex);
			obj.getVar("summo").push_vector(endx);
			obj.getVar("summo").push_vector(180 + endz);
			obj.getVar("summo").push_vector(summolv);
			obj.getVar("summo").push_vector(num);
			obj.getVar("summo").push_vector(obj.getYPos());
		break;
		case 11:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			Chr.getVar("HS_1_bool").setBool(obj.getVar("type").get_vector(0), true);
			local summoindex = sq_GetVectorData(datas, 0);
			local summolv = sq_GetVectorData(datas, 1);
			local num = sq_GetVectorData(datas, 2);
			obj.stopTimeEvent(0);
			local ani = obj.getCustomAnimation(0);
			obj.setCurrentAnimation(ani);
			local objectani = "passiveobject/chang_qing_skill/gunner/animation/hs1/hs-1_cast.ani";
			RemoveAllAniEx(obj,"Face");
			local CreateAni = CreateAni_HS_1(obj,objectani,ENUM_DRAWLAYER_NORMAL,obj.getXPos(),obj.getYPos(),obj.getZPos(),false, false,true);
			obj.getVar("Face").clear_obj_vector();
			obj.getVar("Face").push_obj_vector(CreateAni);
			obj.getVar().setBool(0,true);
			local ObjectTime = sq_GetObjectTime(obj);
			obj.getVar("ObjTime").clear_vector();
			obj.getVar("ObjTime").push_vector(ObjectTime);
			local frontobj = obj.getVar().get_vector(2);
			local posx = 30;
			local endx = sq_GetDistancePos(Chr.getXPos(), obj.getDirection(), posx);
			local endz = 200;
			obj.getVar("summo").clear_vector();
			obj.getVar("summo").push_vector(summoindex);
			obj.getVar("summo").push_vector(endx);
			obj.getVar("summo").push_vector(180 + endz);
			obj.getVar("summo").push_vector(summolv);
			obj.getVar("summo").push_vector(num);
			obj.getVar("summo").push_vector(obj.getYPos());
		break;
		case 12:
			local endx = sq_GetVectorData(datas, 0);
			local endy = sq_GetVectorData(datas, 1);
			local endz = sq_GetVectorData(datas, 2);
			local exppx = sq_GetVectorData(datas, 4);
			local exppy = sq_GetVectorData(datas, 5);
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			Chr.getVar("HS_1_bool").setBool(obj.getVar("type").get_vector(0), true);
			obj.stopTimeEvent(0);
			local ani = obj.getCustomAnimation(0);
			obj.setCurrentAnimation(ani);
			local objectani = "passiveobject/chang_qing_skill/gunner/animation/hs1/hs-1_cast.ani";
			RemoveAllAniEx(obj,"Face");
			local CreateAni = CreateAni_HS_1(obj,objectani,ENUM_DRAWLAYER_NORMAL,obj.getXPos(),obj.getYPos(),obj.getZPos(),false, false,true);
			obj.getVar("Face").clear_obj_vector();
			obj.getVar("Face").push_obj_vector(CreateAni);
			obj.getVar().setBool(0,true);
			local ObjectTime = sq_GetObjectTime(obj);
			obj.getVar("ObjTime").clear_vector();
			obj.getVar("ObjTime").push_vector(ObjectTime);
			local frontobj = obj.getVar().get_vector(2);
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/hologramcast_00.ani", 0, 0, 0, 0, 100, 1.0, 1, 0);
			obj.getVar("summo").clear_vector();
			obj.getVar("summo").push_vector(endx);
			obj.getVar("summo").push_vector(endy);
			obj.getVar("summo").push_vector(endz);
			obj.getVar("summo").push_vector(exppx);
			obj.getVar("summo").push_vector(exppy);
			obj.getVar("flag").clear_vector();
			obj.getVar("flag").push_vector(0);
			sq_SetCurrentPos(obj, endx, endy, endz);
		break;
		case 13:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			Chr.getVar("HS_1_bool").setBool(obj.getVar("type").get_vector(0), true);
			obj.stopTimeEvent(0);
			local ani = obj.getCustomAnimation(0);
			obj.setCurrentAnimation(ani);
			local objectani = "passiveobject/chang_qing_skill/gunner/animation/hs1/hs-1_cast.ani";
			RemoveAllAniEx(obj,"Face");
			local CreateAni = CreateAni_HS_1(obj,objectani,ENUM_DRAWLAYER_NORMAL,obj.getXPos(),obj.getYPos(),obj.getZPos(),false, false,true);
			obj.getVar("Face").clear_obj_vector();
			obj.getVar("Face").push_obj_vector(CreateAni);
			obj.getVar().setBool(0,true);
			local ObjectTime = sq_GetObjectTime(obj);
			obj.getVar("ObjTime").clear_vector();
			obj.getVar("ObjTime").push_vector(ObjectTime);
			local frontobj = obj.getVar().get_vector(2);
			obj.getVar("summo").clear_vector();
			obj.getVar("summo").push_vector(obj.getXPos());
			obj.getVar("summo").push_vector(obj.getYPos());
			obj.getVar("summo").push_vector(obj.getZPos());
		break;
		case 21:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			local ani = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/bomb/suisideexplosionb_04.ani");
			obj.setCurrentAnimation(ani);
			AddaAni_Als(obj, "", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/bomb/suisideexplosionground_00.ani", 0, 0, 0, 0, 100, 1.0, 2, 1);
			local ani = sq_GetCurrentAnimation(obj);
			local expsizerate = obj.getVar("expsizerate").get_vector(0);
			expsizerate = expsizerate.tofloat() / 100;
			ani.setImageRateFromOriginal(expsizerate, expsizerate);
			ani.setAutoLayerWorkAnimationAddSizeRate(expsizerate);
			sq_SetAttackBoundingBoxSizeRate(ani, expsizerate, expsizerate, expsizerate);
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 0);
			local damagrate = 1;
			if(obj.getVar("attackBonusRate").get_vector(1) == 1 && sq_GetLevelData(Chr, 50, 1, sq_GetSkillLevel(Chr, 50)) > 0)
				damagrate = sq_GetLevelData(Chr, 50, 1, sq_GetSkillLevel(Chr, 50)).tofloat() / 100;
			local attackBonusRate = obj.getVar("attackBonusRate").get_vector(0) * damagrate;
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackeHitStunTime(sq_GetCurrentAttackInfo(obj), 0);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate.tointeger());
			local particleCreater = obj.sq_var.GetparticleCreaterMap("HS_1","monster/gunner/robot/particle/rx78_boom.ptl", obj);
			particleCreater.Restart(0);
			particleCreater.SetPos(obj.getXPos(), obj.getYPos(), obj.getZPos() + 70);
			sq_AddParticleObject(obj, particleCreater);
		break;
		case 124:
			local subState = sq_GetVectorData(datas, 0);
			local exppx = sq_GetVectorData(datas, 1);
			local exppy = sq_GetVectorData(datas, 2);
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			obj.getVar("state").push_vector(subState);
			switch (subState)
			{
				case 0:
					local ani = sq_CreateAnimation("", "character/gunner/effect/animation/virtualrush/hologramstartback_00.ani");
					obj.setCurrentAnimation(ani);
					AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/hologramstartbottom_00.ani", 0, 0, 0, 0, 100, 1.0, 2, 1);
					AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/hologramstartfront_00.ani", 0, 0, 0, 0, 100, 1.0, 1, 1);
				break;
				case 1:
					local ani = sq_CreateAnimation("", "character/gunner/effect/animation/virtualrush/hologramloopback_00.ani");
					obj.setCurrentAnimation(ani);
					local als1 = AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/hologramloopbottom_00.ani", 0, 0, 0, 0, 100, 1.0, 2, 1);
					local als2 = AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/hologramloopfront_00.ani", 0, 0, 0, 0, 100, 1.0, 1, 1);
					obj.getVar("loop").clear_obj_vector();
					obj.getVar("loop").push_obj_vector(als1);
					obj.getVar("loop").push_obj_vector(als2);
				break;
				case 2:
					RemoveAllAniEx(obj, "loop");
					local ani = sq_CreateAnimation("", "character/gunner/effect/animation/virtualrush/hologramendback_00.ani");
					obj.setCurrentAnimation(ani);
					AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/hologramendbottom_00.ani", 0, 0, 0, 0, 100, 1.0, 2, 0);
					AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/hologramendfront_00.ani", 0, 0, 0, 0, 100, 1.0, 1, 0);
					if(CNSquirrelAppendage.sq_IsAppendAppendage(Chr, "character/gunner/virtualrush/ap_virtualrush.nut"))
					{
						CNSquirrelAppendage.sq_RemoveAppendage(Chr, "character/gunner/virtualrush/ap_virtualrush.nut");
					}
				break;
			}
		break;
		case 240:
			local subState = sq_GetVectorData(datas, 0);
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			obj.getVar("state").push_vector(subState);
			local summoindex = obj.getVar("summonumindex").get_vector(0);
			if(subState == 0)
			{
				local index = null;
				if(summoindex == 27) index = "character/gunner/effect/animation/virtualrush/hologram/hologramrx78start_01.ani";
				if(summoindex == 28) index = "character/gunner/effect/animation/virtualrush/hologram/hologramez8start_01.ani";
				if(summoindex == 58) index = "character/gunner/effect/animation/virtualrush/hologram/hologramheadingrx78start_01.ani";
				if(summoindex == 59) index = "character/gunner/effect/animation/virtualrush/hologram/hologramfirerx78start_01.ani";
				if(summoindex == 60) index = "character/gunner/effect/animation/virtualrush/hologram/hologramhealrx78start_01.ani";
				if(summoindex == 83) index = "character/gunner/effect/animation/virtualrush/hologram/hologramsparrowfactorystart_00.ani";
				if(summoindex == 84) index = "character/gunner/effect/animation/virtualrush/hologram/hologramsparrowstart_01.ani";
				if(summoindex == 105) index = "character/gunner/effect/animation/virtualrush/hologram/hologramez8exstart_01.ani";
				if(summoindex == 123) index = "character/gunner/effect/animation/virtualrush/hologram/hologramh1start_00.ani";
				if(summoindex == 122) index = "character/gunner/effect/animation/virtualrush/hologram/hologramd1start_01.ani";
				if(summoindex == 121) index = "character/gunner/effect/animation/virtualrush/hologram/hologramg1start_01.ani";
				if(summoindex == 120) index = "character/gunner/effect/animation/virtualrush/hologram/hologramt1start_01.ani";
				if(summoindex == 119) index = "character/gunner/effect/animation/virtualrush/hologram/holograms1start_01.ani";
				local ani = sq_CreateAnimation("", index);
				obj.setCurrentAnimation(ani);
			}
			if(subState == 1)
			{
				local index = null;
				if(summoindex == 27) index = "character/gunner/effect/animation/virtualrush/hologram/hologramrx78loop_00.ani";
				if(summoindex == 28) index = "character/gunner/effect/animation/virtualrush/hologram/hologramez8loop_00.ani";
				if(summoindex == 58) index = "character/gunner/effect/animation/virtualrush/hologram/hologramheadingrx78loop_00.ani";
				if(summoindex == 59) index = "character/gunner/effect/animation/virtualrush/hologram/hologramfirerx78loop_00.ani";
				if(summoindex == 60) index = "character/gunner/effect/animation/virtualrush/hologram/hologramhealrx78loop_00.ani";
				if(summoindex == 83) index = "character/gunner/effect/animation/virtualrush/hologram/hologramsparrowfactoryloop_00.ani";
				if(summoindex == 84) index = "character/gunner/effect/animation/virtualrush/hologram/hologramsparrowloop_00.ani";
				if(summoindex == 105) index = "character/gunner/effect/animation/virtualrush/hologram/hologramez8exloop_00.ani";
				if(summoindex == 123) index = "character/gunner/effect/animation/virtualrush/hologram/hologramh1loop_00.ani";
				if(summoindex == 122) index = "character/gunner/effect/animation/virtualrush/hologram/hologramd1loop_00.ani";
				if(summoindex == 121) index = "character/gunner/effect/animation/virtualrush/hologram/hologramg1loop_00.ani";
				if(summoindex == 120) index = "character/gunner/effect/animation/virtualrush/hologram/hologramt1loop_00.ani";
				if(summoindex == 119) index = "character/gunner/effect/animation/virtualrush/hologram/holograms1loop_00.ani";
				local ani = sq_CreateAnimation("", index);
				obj.setCurrentAnimation(ani);
			}
			if(subState == 2)
			{
				local index = null;
				if(summoindex == 27) index = "character/gunner/effect/animation/virtualrush/hologram/hologramrx78end_02.ani";
				if(summoindex == 28) index = "character/gunner/effect/animation/virtualrush/hologram/hologramez8end_02.ani";
				if(summoindex == 58) index = "character/gunner/effect/animation/virtualrush/hologram/hologramheadingrx78end_02.ani";
				if(summoindex == 59) index = "character/gunner/effect/animation/virtualrush/hologram/hologramfirerx78end_02.ani";
				if(summoindex == 60) index = "character/gunner/effect/animation/virtualrush/hologram/hologramhealrx78end_02.ani";
				if(summoindex == 83) index = "character/gunner/effect/animation/virtualrush/hologram/hologramsparrowfactoryend_02.ani";
				if(summoindex == 84) index = "character/gunner/effect/animation/virtualrush/hologram/hologramsparrowend_02.ani";
				if(summoindex == 105) index = "character/gunner/effect/animation/virtualrush/hologram/hologramez8exend_02.ani";
				if(summoindex == 123) index = "character/gunner/effect/animation/virtualrush/hologram/hologramh1end_02.ani";
				if(summoindex == 122) index = "character/gunner/effect/animation/virtualrush/hologram/hologramd1end_02.ani";
				if(summoindex == 121) index = "character/gunner/effect/animation/virtualrush/hologram/hologramg1end_02.ani";
				if(summoindex == 120) index = "character/gunner/effect/animation/virtualrush/hologram/hologramt1end_02.ani";
				if(summoindex == 119) index = "character/gunner/effect/animation/virtualrush/hologram/holograms1end_02.ani";
				local ani = sq_CreateAnimation("", index);
				obj.setCurrentAnimation(ani);
			}
			if(subState == 3)
			{
				local index = null;
				if(summoindex == 27) index = "character/gunner/effect/animation/virtualrush/teleport/teleportrx78end_00.ani";
				if(summoindex == 28) index = "character/gunner/effect/animation/virtualrush/teleport/teleportez8end_00.ani";
				if(summoindex == 58) index = "character/gunner/effect/animation/virtualrush/teleport/teleportheadingrx78end_00.ani";
				if(summoindex == 59) index = "character/gunner/effect/animation/virtualrush/teleport/teleportfirerx78end_00.ani";
				if(summoindex == 60) index = "character/gunner/effect/animation/virtualrush/teleport/teleporthealrx78end_00.ani";
				if(summoindex == 83) index = "character/gunner/effect/animation/virtualrush/teleport/teleportsparrowfactoryend_00.ani";
				if(summoindex == 84) index = "character/gunner/effect/animation/virtualrush/teleport/teleportsparrowend_00.ani";
				if(summoindex == 105) index = "character/gunner/effect/animation/virtualrush/teleport/teleportez8exend_00.ani";
				if(summoindex == 123) index = "character/gunner/effect/animation/virtualrush/teleport/teleporth1end_00.ani";
				if(summoindex == 122) index = "character/gunner/effect/animation/virtualrush/teleport/teleportd1end_00.ani";
				if(summoindex == 121) index = "character/gunner/effect/animation/virtualrush/teleport/teleportg1end_00.ani";
				if(summoindex == 120) index = "character/gunner/effect/animation/virtualrush/teleport/teleportt1end.ani";
				if(summoindex == 119) index = "character/gunner/effect/animation/virtualrush/teleport/teleports1end_00.ani";
				local ani = sq_CreateAnimation("", index);
				obj.setCurrentAnimation(ani);
			}
		break;
		case 123:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			local ani = sq_CreateAnimation("", "passiveobject/chang_qing_skill/gunner/animation/virtualrush/hologramboomfront_00.ani");
			obj.setCurrentAnimation(ani);
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 1);
			obj.sq_PlaySound("VIRTUALRUSH_EXPLO");
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local num = obj.getVar("num").get_vector(0);
			local addattack = 0;
			if(num >= sq_GetIntData(Chr, 124, 1)) addattack = sq_GetIntData(Chr, 124, 3).tofloat() / 100;
			local attackBonusRate = Chr.sq_GetBonusRateWithPassive(124, 124, 0, 1.0 + addattack);
			print(attackBonusRate)
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate.tointeger());
			local expsizerate = sq_GetIntData(Chr, 124, 4);
			AddaAni_Als(obj, "", "passiveobject/chang_qing_skill/gunner/animation/virtualrush/hologramboombottom_00.ani", 0, 0, 0, 0, 100, 1.0, 2, 0);
			expsizerate = expsizerate.tofloat() / 100;
			ani.setImageRateFromOriginal(expsizerate, expsizerate);
			ani.setAutoLayerWorkAnimationAddSizeRate(expsizerate);
			sq_SetAttackBoundingBoxSizeRate(ani, expsizerate, expsizerate, expsizerate);
		break;
	}
}

function procAppend_po_Gunner_HS1(obj)
{
	local pChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	if (!obj || !pChr) return;
	local state = obj.getVar("state").get_vector(0);
	if (!pChr)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	local pChrstate = pChr.getState();
	if(pChrstate == 5 && obj.getVar("die").getBool(0) == false)
	{
		if(state < 20)
			sq_SendDestroyPacketPassiveObject(obj);
		if(state == 124 && state != 2)
		{
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			sq_IntVectorPush(pIntVec, 2);
			obj.addSetStatePacket(124, pIntVec, STATE_PRIORITY_AUTO, false, "");
		}
		if(state == 240 && state != 2)
		{
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			sq_IntVectorPush(pIntVec, 2);
			obj.addSetStatePacket(240, pIntVec, STATE_PRIORITY_AUTO, false, "");
		}
		obj.getVar("die").setBool(0, true);
	}
	local xpos = obj.getVar().get_vector(0);
	local zpos = obj.getVar().get_vector(1);
	local objDirection = obj.getDirection();
	local pChrDirection = pChr.getDirection();
	local ObjTime = obj.getVar("ObjTime").get_vector(0);
	local Time = sq_GetObjectTime(obj);
	local currentT = Time - ObjTime;
	switch(state)
	{
		case 0:
			local var = obj.getVar();
			local xDistance = 70;
			local timer = var.get_ct_vector(0);
			if(!timer) return;
			local currentTime = timer.Get();
			local zDistance = sq_GetAccel(0, 35, currentTime, 300, true);
			local z = sq_GetShuttleValue(zpos, zpos + 5, currentTime, 900);
			sq_setCurrentAxisPos(obj, 0, pChr.getXPos() + (pChr.getDirection() == 0 ? -xpos : xpos));
			sq_setCurrentAxisPos(obj, 1, pChr.getYPos() - 1);
			sq_setCurrentAxisPos(obj, 2, pChr.getZPos() + z);
			if(pChrDirection != objDirection)
			{
				obj.setDirection(pChrDirection);
				local FaceDirection = obj.getVar("Face").get_obj_vector(0);
				if (FaceDirection)
				{
					sq_SetCurrentDirection(FaceDirection, pChrDirection);
				}
			}
		break;
		case 10:
			local endx = obj.getVar("summo").get_vector(1);
			local endz = obj.getVar("summo").get_vector(2);
			if (currentT <= 100)
			{
				local dstx = sq_GetAccel(obj.getXPos(), endx, currentT, 100, false);
				local dstz = sq_GetAccel(obj.getZPos(), endz, currentT, 100, false);
				sq_setCurrentAxisPos(obj, 0, dstx);
				sq_setCurrentAxisPos(obj, 2, dstz);
			}
			else if (currentT > 100 && currentT <= 400)
			{
				sq_setCurrentAxisPos(obj, 0, endx);
				sq_setCurrentAxisPos(obj, 1, obj.getYPos());
				sq_setCurrentAxisPos(obj, 2, endz);
				if (obj.getVar().getBool(0))
				{
					local ani = "passiveobject/chang_qing_skill/gunner/animation/hs1/callrobot_01.ani";
					CreateAni_HS_1(obj, ani, ENUM_DRAWLAYER_NORMAL, endx, obj.getYPos(), endz - 180, false, false, false);
					pChr.getVar("HS1summotype").set_vector(1, 1);
					local id = obj.getVar("summo").get_vector(0);
					sq_BinaryStartWrite();
					sq_BinaryWriteByte(3);
					sq_BinaryWriteDword(id);
					sq_BinaryWriteWord(0);
					sq_BinaryWriteByte(obj.getVar("summo").get_vector(3));
					sq_BinaryWriteWord(-1);
					sq_BinaryWriteWord(0);
					sq_BinaryWriteByte(0);
					sq_BinaryWriteByte(4);
					sq_BinaryWriteByte(4);
					sq_BinaryWriteDword(99990000);
					sq_BinaryWriteDword(-1);
					sq_BinaryWriteByte(0);
					local z = 0;
					if(id == 60018) z = 150;
					local y = 0;
					if(obj.getVar("summo").get_vector(4) == 1) y = 20;
					sq_SendCreatePassiveObjectPacketPos(pChr, 48024, 0, endx, obj.getYPos() + y, z);
					if(obj.getVar("summo").get_vector(4) == 1)
						sq_SendCreatePassiveObjectPacketPos(pChr, 48024, 0, endx, obj.getYPos() - y, z);
					pChr.getVar("HS1summotype").set_vector(0, id);
					obj.getVar("y").clear_vector();
					obj.getVar("y").push_vector(obj.getYPos());
					obj.getVar().setBool(0, false);
				}
			}
			else if (currentT > 400 && currentT <= 800)
			{
				local dstx = sq_GetAccel(endx, pChr.getXPos() + (pChr.getDirection() == 0 ? -xpos : xpos), currentT - 400, 400, false);
				local dsty = sq_GetAccel(obj.getVar("y").get_vector(0), pChr.getYPos(), currentT - 400, 400, false);
				local dstz = sq_GetAccel(endz, pChr.getZPos() + zpos, currentT - 400, 400, false);
				sq_setCurrentAxisPos(obj, 0, dstx);
				sq_setCurrentAxisPos(obj, 1, dsty);
				sq_setCurrentAxisPos(obj, 2, dstz);
				if(pChrDirection != objDirection)
				{
					obj.setDirection(pChrDirection);
					local FaceDirection = obj.getVar("Face").get_obj_vector(0);
					if (FaceDirection)
					{
						sq_SetCurrentDirection(FaceDirection, pChrDirection);
					}
				}
			}
			else if (currentT > 800)
			{
				local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				sq_IntVectorPush(pIntVec, 0);
				obj.addSetStatePacket(0, pIntVec, STATE_PRIORITY_AUTO, false, "");
			}
		break;
		case 11:
			local endx = obj.getVar("summo").get_vector(1);
			local endz = obj.getVar("summo").get_vector(2);
			if (currentT <= 100)
			{
				local dstx = sq_GetAccel(obj.getXPos(), endx, currentT, 100, false);
				local dstz = sq_GetAccel(obj.getZPos(), endz, currentT, 100, false);
				sq_setCurrentAxisPos(obj, 0, dstx);
				sq_setCurrentAxisPos(obj, 2, dstz);
			}
			else if (currentT > 100 && currentT <= 400)
			{
				sq_setCurrentAxisPos(obj, 0, endx);
				sq_setCurrentAxisPos(obj, 1, obj.getYPos());
				sq_setCurrentAxisPos(obj, 2, endz);
				if (obj.getVar().getBool(0))
				{
					local ani = "passiveobject/chang_qing_skill/gunner/animation/hs1/a-team/callrobot_01.ani";
					CreateAni_HS_1(obj, ani, ENUM_DRAWLAYER_NORMAL, endx, obj.getYPos(), endz - 380, false, false, false);
					obj.sq_PlaySound("R_HS_1_02");
					obj.sq_PlaySound("HS_1_CAST");
					pChr.getVar("HS1summotype").set_vector(1 + obj.getVar("type").get_vector(0), 2);
					local id = [600121, 600120, 600117, 600118, 600119];
					local sx = [100, 30, 30, -40, -40];
					local sy = [0, 20, -20, 40, -40];
					local chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
					local skillLevel = chr.sq_GetSkillLevel(123);
					local time = sq_GetLevelData(chr, 123, 1, skillLevel);
					for (local i = 0; i < 5; i++)
					{
						sq_BinaryStartWrite();
						sq_BinaryWriteByte(3);
						sq_BinaryWriteDword(id[i]);
						sq_BinaryWriteWord(0);
						sq_BinaryWriteByte(obj.getVar("summo").get_vector(3));
						sq_BinaryWriteWord(-1);
						sq_BinaryWriteWord(0);
						sq_BinaryWriteByte(1);
						sq_BinaryWriteByte(4);
						sq_BinaryWriteByte(4);
						sq_BinaryWriteDword(999999999);
						sq_BinaryWriteDword(-1);
						sq_BinaryWriteByte(0);
						local x = sq_GetDistancePos(endx, obj.getDirection(), sx[i]);
						local y = sy[i];
						sq_SendCreatePassiveObjectPacketPos(pChr, 48024, 0, x, obj.getYPos() + y, 0);
						pChr.getVar("HS1summotype").set_vector(0, id[i]);
						obj.getVar("y").clear_vector();
						obj.getVar("y").push_vector(obj.getYPos());
					}
					obj.getVar().setBool(0, false);
				}
			}
			else if (currentT > 400 && currentT <= 800)
			{
				local dstx = sq_GetAccel(endx, pChr.getXPos() + (pChr.getDirection() == 0 ? -xpos : xpos), currentT - 400, 400, false);
				local dsty = sq_GetAccel(obj.getVar("y").get_vector(0), pChr.getYPos(), currentT - 400, 400, false);
				local dstz = sq_GetAccel(endz, pChr.getZPos() + zpos, currentT - 400, 400, false);
				sq_setCurrentAxisPos(obj, 0, dstx);
				sq_setCurrentAxisPos(obj, 1, dsty);
				sq_setCurrentAxisPos(obj, 2, dstz);
				if(pChrDirection != objDirection)
				{
					obj.setDirection(pChrDirection);
					local FaceDirection = obj.getVar("Face").get_obj_vector(0);
					if (FaceDirection)
					{
						sq_SetCurrentDirection(FaceDirection, pChrDirection);
					}
				}
			}
			else if (currentT > 800)
			{
				local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				sq_IntVectorPush(pIntVec, 0);
				obj.addSetStatePacket(0, pIntVec, STATE_PRIORITY_AUTO, false, "");
			}
		break;
		case 12:
			local endx = obj.getVar("summo").get_vector(0);
			local endy = obj.getVar("summo").get_vector(1);
			local endz = obj.getVar("summo").get_vector(2);
			local pChrstate = pChr.getState();
			local pChrsubstate = pChr.getSkillSubState();
			local looptime = sq_GetIntData(pChr, 124, 0);
			if (currentT <= looptime)
			{
				if(pChr.getVar("vtlexppointmark").get_vector(0) != obj.getVar("summo").get_vector(3)
				|| pChr.getVar("vtlexppointmark").get_vector(1) != obj.getVar("summo").get_vector(4))
				{
					sq_SetCurrentPos(obj, pChr.getVar("vtlexppointmark").get_vector(0), pChr.getVar("vtlexppointmark").get_vector(1), endz);
				}
				if(pChr.getVar("summonum").get_vector(0) <= 3)
				{
					HS1summo_rx78(obj);
					HS1summo_ez8(obj);
					HS1summo_mechadrop(obj);
					HS1summo_factory(obj);
					HS1summo_ez10(obj);
					HS1summo_ateam(obj);
				}
			}
			else if (currentT > looptime && pChr.getVar("flag").get_vector(0) != 1)
			{
				if(pChrstate == 124 && pChrsubstate == 1)
				{
					pChr.sq_IntVectClear();
					pChr.sq_IntVectPush(2);
					pChr.sq_AddSetStatePacket(124, STATE_PRIORITY_USER, true);
				}
				local count = pChr.getMyPassiveObjectCount(24240);
				for( local i = 0; i < count; ++i)
				{
					local object = pChr.getMyPassiveObject(24240, i);
					if(object)
					{
						local objectstate = object.getVar("state").get_vector(0);
						if(objectstate == 124)
						{
							if(object.getVar("state").get_vector(1) == 0 || object.getVar("state").get_vector(1) == 1)
							{
								local pIntVec = sq_GetGlobalIntVector();
								sq_IntVectorClear(pIntVec);
								sq_IntVectorPush(pIntVec, 2);
								object.addSetStatePacket(124, pIntVec, STATE_PRIORITY_AUTO, false, "");
							}
						}
						if(objectstate == 240)
						{
							if(object.getVar("state").get_vector(1) == 0 || object.getVar("state").get_vector(1) == 1)
							{
								local pIntVec = sq_GetGlobalIntVector();
								sq_IntVectorClear(pIntVec);
								sq_IntVectorPush(pIntVec, 2);
								object.addSetStatePacket(240, pIntVec, STATE_PRIORITY_AUTO, false, "");
							}
						}
					}
				}
			}
		break;
		case 13:
			local endx = obj.getVar("summo").get_vector(0);
			local endy = obj.getVar("summo").get_vector(1);
			local endz = obj.getVar("summo").get_vector(2);
			if(currentT <= 600)
			{
				local dstx = sq_GetAccel(endx, pChr.getXPos() + (pChr.getDirection() == 0 ? -xpos : xpos), currentT, 600, true);
				local dsty = sq_GetAccel(endy, pChr.getYPos(), currentT, 600, false);
				local dstz = sq_GetAccel(endz, pChr.getZPos() + zpos, currentT, 600, false);
				sq_setCurrentAxisPos(obj, 0, dstx);
				sq_setCurrentAxisPos(obj, 1, dsty);
				sq_setCurrentAxisPos(obj, 2, dstz);
				if(pChrDirection != objDirection)
				{
					obj.setDirection(pChrDirection);
					local FaceDirection = obj.getVar("Face").get_obj_vector(0);
					if (FaceDirection)
					{
						sq_SetCurrentDirection(FaceDirection, pChrDirection);
					}
				}
			}
			else if(currentT > 600)
			{
				local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				sq_IntVectorPush(pIntVec, 0);
				obj.addSetStatePacket(0, pIntVec, STATE_PRIORITY_AUTO, false, "");
			}
		break;
		case 124:
			local endx = pChr.getVar("vtlexppointmark").get_vector(0);
			local endy = pChr.getVar("vtlexppointmark").get_vector(1);
			if(pChr.getVar("vtlexppointmark").get_vector(0) != obj.getVar("expp").get_vector(0)
			|| pChr.getVar("vtlexppointmark").get_vector(1) != obj.getVar("expp").get_vector(1))
			{
				sq_SetCurrentPos(obj, pChr.getVar("vtlexppointmark").get_vector(0), pChr.getVar("vtlexppointmark").get_vector(1), 0);
			}
		break;
		case 240:
			if(pChr.getVar("vtlexppointmark").get_vector(0) != obj.getVar("expp").get_vector(0)
			|| pChr.getVar("vtlexppointmark").get_vector(1) != obj.getVar("expp").get_vector(1))
			{
				local endx = sq_GetDistancePos(pChr.getVar("vtlexppointmark").get_vector(0), obj.getDirection(), obj.getVar("pos").get_vector(0));
				local endy = pChr.getVar("vtlexppointmark").get_vector(1) + obj.getVar("pos").get_vector(1);
				local summoindex = obj.getVar("summonumindex").get_vector(0);
				if(summoindex == 84)
				{
					sq_setCurrentAxisPos(obj, 0, endx);
					sq_setCurrentAxisPos(obj, 1, endy);
				}
				else
					sq_SetCurrentPos(obj, endx, endy, 0);
				obj.getVar("flag").set_vector(0, 1);
			}
		break;
	}
}

function onTimeEvent_po_Gunner_HS1(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return;
	local state = obj.getVar("state").get_vector(0);
	local pChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	switch(state)
	{
		case 0:
			switch(timeEventIndex)
			{
				case 0:
				local Facetype = [
				"passiveobject/chang_qing_skill/gunner/animation/hs1/Hs-1_Loading.ani",
				"passiveobject/chang_qing_skill/gunner/animation/hs1/hs-1_countdown.ani",
				"passiveobject/chang_qing_skill/gunner/animation/hs1/hs-1_standby.ani",
				"passiveobject/chang_qing_skill/gunner/animation/hs1/hs-1_town.ani"];
				local num = timeEventCount%4;
				local Faceani = Facetype[num];
				RemoveAllAniEx(obj,"Face");
				local Face = CreateAni_HS_1(obj,Faceani,ENUM_DRAWLAYER_NORMAL,obj.getXPos(),obj.getYPos(),obj.getZPos(),false, false,true);
				obj.getVar("Face").clear_obj_vector();
				obj.getVar("Face").push_obj_vector(Face);
				break;
			}
		break;
	}
	return false;
}

function onEndCurrentAni_po_Gunner_HS1(obj)
{
	if(!obj) return;
	local pChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	local state = obj.getVar("state").get_vector(0);
	if(state == 21)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}else if(state == 124)
	{
		local substate = obj.getVar("state").get_vector(1);
		if(substate == 0)
		{
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			sq_IntVectorPush(pIntVec, 1);
			obj.addSetStatePacket(124, pIntVec, STATE_PRIORITY_AUTO, false, "");
		}else if (substate == 2)
		{
			local count = pChr.getMyPassiveObjectCount(24240);
			for( local i = 0; i < count; ++i)
			{
				local object = pChr.getMyPassiveObject(24240, i);
				if(object)
				{
					if (object.getVar("state").get_vector(0) == 12)
					{
						local pIntVec = sq_GetGlobalIntVector();
						sq_IntVectorClear(pIntVec);
						object.addSetStatePacket(13, pIntVec, STATE_PRIORITY_AUTO, false, "");
					}
				}
			}
			if(pChr.getVar("summonum").get_vector(0) > 0)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(123);
				sq_BinaryWriteDword(pChr.getVar("summonum").get_vector(0));
				sq_SendCreatePassiveObjectPacket(obj, 24240, 0, 0, 0, 0, obj.getDirection());
			}
			sq_SendDestroyPacketPassiveObject(obj);
		}
	}else if(state == 240)
	{
		local substate = obj.getVar("state").get_vector(1);
		if(substate == 0)
		{
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			sq_IntVectorPush(pIntVec, substate + 1);
			obj.addSetStatePacket(240, pIntVec, STATE_PRIORITY_AUTO, false, "");
		}else if(substate == 3)
		{
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			sq_IntVectorPush(pIntVec, 2);
			obj.addSetStatePacket(240, pIntVec, STATE_PRIORITY_AUTO, false, "");
		}
		else
			sq_SendDestroyPacketPassiveObject(obj);
	}else if(state == 123)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
}

function onDestroyObject_po_Gunner_HS1(obj, destroyObj)
{
	if(!obj) return;
	local state = obj.getVar("state").get_vector(0);
	local pChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	if(state == 124)
	{
		RemoveAllAniEx(obj, "loop");
	}
}


function HS1summo_rx78(obj)
{
	local Chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	if(Chr.sq_IsEnterSkill(27) != -1)
	{
		local UseSkill = Chr.sq_IsUseSkill(27);
		if(UseSkill && Chr.getVar("skill").get_vector(0) == 0)
		{
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotafront_00.ani", 0, 0, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotaback_00.ani", 0, -1, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			local endx = sq_GetDistancePos(Chr.getVar("vtlexppointmark").get_vector(0), obj.getDirection(), -30);
			local endy = Chr.getVar("vtlexppointmark").get_vector(1) - 10;
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(240);
			sq_BinaryWriteDword(27);
			sq_BinaryWriteDword(-30);
			sq_BinaryWriteDword(-10);
			sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(0));
			sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(1));
			sq_SendCreatePassiveObjectPacketPos(Chr, 24240, 0, endx, endy, 0);
			endy = Chr.getVar("vtlexppointmark").get_vector(1) + 10;
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(240);
			sq_BinaryWriteDword(27);
			sq_BinaryWriteDword(-30);
			sq_BinaryWriteDword(10);
			sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(0));
			sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(1));
			sq_SendCreatePassiveObjectPacketPos(Chr, 24240, 0, endx, endy, 0);
			Chr.getVar("skill").set_vector(0, 1);
			Chr.getVar("summonum").set_vector(0, Chr.getVar("summonum").get_vector(0) + sq_GetIntData(Chr, 124, 2));
		}
	}
}

function HS1summo_ez8(obj)
{
	local Chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	if(Chr.sq_IsEnterSkill(28) != -1)
	{
		local UseSkill = Chr.sq_IsUseSkill(28);
		if(UseSkill && Chr.getVar("skill").get_vector(1) == 0)
		{
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotafront_00.ani", 0, 0, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotaback_00.ani", 0, -1, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			local endx = sq_GetDistancePos(Chr.getVar("vtlexppointmark").get_vector(0), obj.getDirection(), 30);
			local endy = Chr.getVar("vtlexppointmark").get_vector(1);
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(240);
			sq_BinaryWriteDword(28);
			sq_BinaryWriteDword(30);
			sq_BinaryWriteDword(0);
			sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(0));
			sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(1));
			sq_SendCreatePassiveObjectPacketPos(Chr, 24240, 0, endx, endy, 0);
			Chr.getVar("skill").set_vector(1, 1);
			Chr.getVar("summonum").set_vector(0, Chr.getVar("summonum").get_vector(0) + sq_GetIntData(Chr, 124, 2));
		}
	}
}

function HS1summo_mechadrop(obj)
{
	local Chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	if(Chr.sq_IsEnterSkill(59) != -1)
	{
		local UseSkill = Chr.sq_IsUseSkill(59);
		if(UseSkill && Chr.getVar("skill").get_vector(2) == 0)
		{
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotafront_00.ani", 0, 0, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotaback_00.ani", 0, -1, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			for (local  i = 0; i < 8; i++)
			{
				local random = sq_getRandom(58, 60);
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(240);
				sq_BinaryWriteDword(random);
				local x = -80 + i * 60;
				if(i > 3) x = -320 + i * 60;
				sq_BinaryWriteDword(x);
				local y = 60;
				if(i > 3) y = -60
				sq_BinaryWriteDword(y);
				sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(0));
				sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(1));
				local endx = sq_GetDistancePos(Chr.getVar("vtlexppointmark").get_vector(0), obj.getDirection(), x);
				local endy = Chr.getVar("vtlexppointmark").get_vector(1) + y;
				sq_SendCreatePassiveObjectPacketPos(Chr, 24240, 0, endx, endy, 0);
			}
			Chr.getVar("skill").set_vector(2, 1);
			Chr.getVar("summonum").set_vector(0, Chr.getVar("summonum").get_vector(0) + sq_GetIntData(Chr, 124, 2));
		}
	}
}

function HS1summo_factory(obj)
{
	local Chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	if(Chr.sq_IsEnterSkill(83) != -1)
	{
		local UseSkill = Chr.sq_IsUseSkill(83);
		if(UseSkill && Chr.getVar("skill").get_vector(3) == 0)
		{
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotafront_00.ani", 0, 0, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotaback_00.ani", 0, -1, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			local endx = sq_GetDistancePos(Chr.getVar("vtlexppointmark").get_vector(0), obj.getDirection(), -150);
			local endy = Chr.getVar("vtlexppointmark").get_vector(1);
			for (local  i = 0; i < 8; i++)
			{
				local ranx = -60 + i * 30;
				if(i > 3) ranx = -180 + i * 30;
				local rany =  10;
				if(i > 3) rany = -10;
				local x = endx + ranx;
				local y = endy + rany;
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(240);
				sq_BinaryWriteDword(84);
				sq_BinaryWriteDword(ranx - 150);
				sq_BinaryWriteDword(rany);
				sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(0));
				sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(1));
				sq_SendCreatePassiveObjectPacketPos(Chr, 24240, 0, x, y, 0);
			}
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(240);
			sq_BinaryWriteDword(83);
			sq_BinaryWriteDword(-150);
			sq_BinaryWriteDword(0);
			sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(0));
			sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(1));
			sq_SendCreatePassiveObjectPacketPos(Chr, 24240, 0, endx, endy, 0);
			Chr.getVar("skill").set_vector(3, 1);
			Chr.getVar("summonum").set_vector(0, Chr.getVar("summonum").get_vector(0) + sq_GetIntData(Chr, 121, 2));
		}
	}
}

function HS1summo_ez10(obj)
{
	local Chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	if(Chr.sq_IsEnterSkill(105) != -1)
	{
		local UseSkill = Chr.sq_IsUseSkill(105);
		if(UseSkill && Chr.getVar("skill").get_vector(4) == 0)
		{
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotafront_00.ani", 0, 0, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotaback_00.ani", 0, -1, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			local endx = sq_GetDistancePos(Chr.getVar("vtlexppointmark").get_vector(0), obj.getDirection(), -90);
			local endy = Chr.getVar("vtlexppointmark").get_vector(1);
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(240);
			sq_BinaryWriteDword(105);
			sq_BinaryWriteDword(-90);
			sq_BinaryWriteDword(0);
			sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(0));
			sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(1));
			sq_SendCreatePassiveObjectPacketPos(Chr, 24240, 0, endx, endy, 0);
			Chr.getVar("skill").set_vector(4, 1);
			Chr.getVar("summonum").set_vector(0, Chr.getVar("summonum").get_vector(0) + sq_GetIntData(Chr, 124, 2));
		}
	}
}

function HS1summo_ateam(obj)
{
	local Chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	if(Chr.sq_IsEnterSkill(123) != -1)
	{
		local UseSkill = Chr.sq_IsUseSkill(123);
		if(UseSkill && Chr.getVar("skill").get_vector(5) == 0)
		{
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotafront_00.ani", 0, 0, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			AddaAni_Als(obj, "", "character/gunner/effect/animation/virtualrush/castrobotaback_00.ani", 0, -1, -obj.getZPos(), 0, 100, 1.0, 1, 0);
			for (local i = 0; i < 5; i++)
			{
				local sx = [100, 30, 30, -40, -40];
				local sy = [0, 20, -20, 40, -40];
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(240);
				sq_BinaryWriteDword(123 - i);
				sq_BinaryWriteDword(sx[i]);
				sq_BinaryWriteDword(sy[i]);
				sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(0));
				sq_BinaryWriteDword(Chr.getVar("vtlexppointmark").get_vector(1));
				local endx = sq_GetDistancePos(Chr.getVar("vtlexppointmark").get_vector(0), obj.getDirection(), sx[i]);
				local endy = Chr.getVar("vtlexppointmark").get_vector(1) + sy[i];
				sq_SendCreatePassiveObjectPacketPos(Chr, 24240, 0, endx, endy, 0);
			}
			Chr.getVar("skill").set_vector(5, 1);
			Chr.getVar("summonum").set_vector(0, Chr.getVar("summonum").get_vector(0) + sq_GetIntData(Chr, 124, 2));
		}
	}
}
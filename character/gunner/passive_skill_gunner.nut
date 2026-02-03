function ProcPassiveSkill_Gunner(obj, skill_index, skill_level)
{
 switch(skill_index)
 {
 case 119://Ñ¦Ìþð¾â¢
	if(skill_level > 0)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/gunner/hs_1/ap_hs1.nut", true);
	}
	else
	{
		if (CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/gunner/hs_1/ap_hs1.nut")) 
		{
			CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/gunner/hs_1/ap_hs1.nut");
		}
	}
 break;
 case 126://ñ§×Ççóëù
	if(skill_level > 0)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/gunner/zuolunaoyi/ap_zuolunaoyi.nut", true);
	}
 break;
case 100://â¢ÒÀïñ÷×
	if(skill_level > 0)
	{
	local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/gunner/bowgunmastery/ap_bowgunmastery.nut", true);
	}
 break;
case 174://ô÷âúæ½ËÇ
	if(skill_level > 0)
	{
		if(!obj || sq_isPVPMode()) return;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/gunner/appendage/ap_gunner_comminterrupt.nut", true);
	}
 break;
 case 254://ãêîæü°á¥
	if(skill_level > 0)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/gunner/latentability/ap_latentability.nut", true);
	}
 break;
 
 }

 return true;
} ;


function RemoveAllAniEx(obj, var )
{
	if (!var)
	{
		var = "aniobj";
	}
	local sq_var = obj.getVar(var);
	local size = sq_var.get_obj_vector_size();
	for( local i = 0; i < size; i++)
	{
		local aniobj = sq_var.get_obj_vector(i);
		if (aniobj)
		{
			aniobj.setValid(false);
		}
	}
	obj.getVar(var).clear_obj_vector();
}

function CreateAni_HS_1(obj, ani, layer, x, y, z, ratesize, speed, Parent)
{
	local ani = sq_CreateAnimation("", ani);
	if (ratesize != false)
	{
		ani.setImageRateFromOriginal(ratesize, ratesize);
		ani.setAutoLayerWorkAnimationAddSizeRate(ratesize);
	}
	if (speed != false)
	{
		ani.setSpeedRate(speed);
	}
	local pool = sq_CreatePooledObject(ani, true);
	pool = sq_SetEnumDrawLayer(pool, layer);
	sq_SetCurrentDirection(pool, obj.getDirection());
	pool.setCurrentPos(x, y, z);
	if(Parent)
	{
		sq_moveWithParent(obj, pool);
	}
	sq_AddObject(obj, pool, OBJECTTYPE_DRAWONLY, false);
	return pool;
}

function Gunner_2nd_Gunner_HS1(obj)
{
	if (sq_GetSkillLevel(obj, 119) > 0)
	{
		local HS1count = obj.getMyPassiveObjectCount(24240);
		if (HS1count < 1)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(0);
			obj.sq_WriteDword(50);
			obj.sq_WriteDword(100);
			obj.sq_SendCreatePassiveObjectPacket(24240, 0, 50, 0, 100);
			obj.sq_StartWrite();
			obj.sq_WriteDword(1);
			obj.sq_WriteDword(-50);
			obj.sq_WriteDword(80);
			obj.sq_SendCreatePassiveObjectPacket(24240, 0, -50, 0, 100);
			obj.getVar("HS1summotype").clear_vector();
			obj.getVar("HS1summotype").push_vector(0);
			obj.getVar("HS1summotype").push_vector(0);
			obj.getVar("HS1summotype").push_vector(0);
		}
		if(obj.getVar("HS1summotype").get_vector(1) == 1)
		{
			local Count = obj.getMyPassiveObjectCount(48024);
			for(local i = 0; i < Count; ++i)
			{
				local object = obj.getMyPassiveObject(48024, i);
				if(object)
				{
					if(object.getVar("Objectsummo").getBool(0) == false)
					{
						local type = obj.getVar("HS1summotype").get_vector(0);
						local anitype = null;
						if(type == 60002) anitype = "passiveobject/chang_qing_skill/gunner/animation/hs1/rx78_02.ani";
						if(type == 60003) anitype = "passiveobject/chang_qing_skill/gunner/animation/hs1/countdown_02.ani";
						if(type == 60004) anitype = "passiveobject/chang_qing_skill/gunner/animation/hs1/exs_05.ani";
						if(type == 60062) anitype = "passiveobject/chang_qing_skill/gunner/animation/hs1/exs_05.ani";
						if(type == 60060) anitype = "passiveobject/chang_qing_skill/gunner/animation/hs1/ez8ex_01.ani";
						if(type == 60018)
						{
							anitype = "passiveobject/chang_qing_skill/gunner/animation/hs1/tempester_02.ani";
							sq_setCurrentAxisPos(object, 2, 150);
						}
						local ani = sq_CreateAnimation("", anitype);
						object.setCurrentAnimation(ani);
						obj.getVar("HS1summotype").set_vector(2, 0);
						object.getVar("Objectsummo").setBool(0, true);
						obj.getVar("HS1summotype").set_vector(1, 0);
					}
				}
			}
		}
		if(obj.getVar("HS1summotype").get_vector(1) == 2 || obj.getVar("HS1summotype").get_vector(2) == 2)
		{
			local Count = obj.getMyPassiveObjectCount(48024);
			for(local i = 0; i < Count; ++i)
			{
				local object = obj.getMyPassiveObject(48024, i);
				if(object)
				{
					if(object.getVar("Objectsummo").getBool(0) == false)
					{
						local type = obj.getVar("HS1summotype").get_vector(0);
						local anitype = "null";
						anitype = "null";
						local ani = sq_CreateAnimation("", anitype);
						object.setCurrentAnimation(ani);
						object.getVar("Objectsummo").setBool(0, true);
						if(obj.getVar("HS1summotype").get_vector(1) == 2)
							obj.getVar("HS1summotype").set_vector(1, 3);
						if(obj.getVar("HS1summotype").get_vector(2) == 2)
							obj.getVar("HS1summotype").set_vector(2, 3);
					}
				}
			}
		}
		if(obj.getVar("HS1summotype").get_vector(1) == 3 || obj.getVar("HS1summotype").get_vector(2) == 3)
		{
			local objMan = obj.getObjectManager();
			for (local i = 0; i < objMan.getCollisionObjectNumber(); i++)
			{
				local object = objMan.getCollisionObject(i);
				if (object && object.isObjectType(OBJECTTYPE_MONSTER) && !obj.isEnemy(object))
				{
					local monObj = sq_GetCNRDObjectToActiveObject(object);
					if (monObj)
					{
						if(object.getCollisionObjectIndex() == 600121 
							|| object.getCollisionObjectIndex() == 600120
							|| object.getCollisionObjectIndex() == 600119
							|| object.getCollisionObjectIndex() == 600118
							|| object.getCollisionObjectIndex() == 600117)
						{
							if (monObj.getVar("Objadd").getBool(0) ==  false)
							{
								local AddAppendage = CNSquirrelAppendage.sq_AppendAppendage(monObj, obj, 123, true, "character/gunner/hs_1/ap_ateam.nut", true);
								monObj.getVar("Objadd").setBool(0, true);
								obj.getVar("HS1summotype").set_vector(1, 0);
							}
						}
					}
				}
			}
		}
	}
}

function SetOldSkill_HS_1(obj, objindex, lv, num, x, y, z )
{
	local count = obj.getMyPassiveObjectCount(24240);
	for( local i = 0; i < count; ++i)
	{
		local object = obj.getMyPassiveObject(24240, i);
		if(object)
		{
			if(object.getVar("state").get_vector(0) >= 20) return;
			if (object.getVar("state").get_vector(0) == 0)
			{
				local sound = "null";
				if(objindex == 60018) sound = "GN_TRMPESTER";
				if(objindex == 60004 || objindex == 60062) sound = "GN_VIPER";
				if(objindex == 60002) sound = "GN_LADNRUNNER";
				if(objindex == 60060 || objindex == 60003) sound = "R_GN_COUNTDOWN";
				obj.sq_PlaySound(sound);
				local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				sq_IntVectorPush(pIntVec, objindex);
				sq_IntVectorPush(pIntVec, lv);
				sq_IntVectorPush(pIntVec, num);
				if(num < 5)
					object.addSetStatePacket(10, pIntVec, STATE_PRIORITY_AUTO, false, "");
				if(num == 5)
					object.addSetStatePacket(11, pIntVec, STATE_PRIORITY_AUTO, false, "");
				local state = obj.getState();
				if (state == 14)
				{
					obj.sq_IntVectClear();
					obj.sq_AddSetStatePacket(14, STATE_PRIORITY_IGNORE_FORCE, true);
				}
				else
				{
					obj.sq_IntVectClear();
					obj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, true);
				}
				return;
			}
		}
	}
}
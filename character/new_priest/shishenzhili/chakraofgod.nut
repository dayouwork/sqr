

function onProcCon_chakraofgod(obj)//
{
	if(!obj) return;
	local skill_level = sq_GetSkillLevel(obj, SKILL_CHAKRAOFGOD);
	if(skill_level >0)
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/shishenzhili/ap_mailun_lieyan.nut") == true)
		{
			local PObj = obj.getMyPassiveObject(24001, obj.getMyPassiveObjectCount(24001)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/fire/quakearea_crashb.ani", -30, 0, 0);
					obj.sq_SendCreatePassiveObjectPacket(26060, 0, 40, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24014, obj.getMyPassiveObjectCount(24014)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local image = sq_CreateDrawOnlyObject(PObj,"character/priest/effect/animation/chakraofgod/fire/throwweapon_weaponh3.ani",ENUM_DRAWLAYER_NORMAL,true);
					local imageAni = image.getCurrentAnimation();
					local size = obj.sq_GetIntData(50, 5);
					size = size.tofloat()/100.0;//
					imageAni.Proc();
					imageAni.setImageRateFromOriginal(size, size);
					imageAni.setAutoLayerWorkAnimationAddSizeRate(size);
					sq_moveWithParent(PObj, image);
					//local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/fire/throwweapon_weaponh3.ani", 0, 0, 0);
					//sq_moveWithParent(PObj, Ani);//gen
				}
			}
			local PObj = obj.getMyPassiveObject(24015, obj.getMyPassiveObjectCount(24015)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/fire/repeatedsmash_swingfinalc.ani", 20, -20, 0);
					obj.sq_SendCreatePassiveObjectPacket(26060, 0, 170, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24016, obj.getMyPassiveObjectCount(24016)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					obj.sq_SendCreatePassiveObjectPacket(26060, 0, 150, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24018, obj.getMyPassiveObjectCount(24018)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{	
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/fire/antiairupper_a.ani", 170, 0, 0);
					obj.sq_SendCreatePassiveObjectPacket(26060, 0, -200, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24041, obj.getMyPassiveObjectCount(24041)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/fire/groundcrash_smashfinalc.ani", -130, 0, 0);
					obj.sq_SendCreatePassiveObjectPacket(26060, 0, 130, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24036, obj.getMyPassiveObjectCount(24036)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/fire/repeatedsmash_swingfinalc.ani", 20, -20, 0);
					obj.sq_SendCreatePassiveObjectPacket(26060, 0, 170, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24037, obj.getMyPassiveObjectCount(24037)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/fire/repeatedsmash_swingfinalc.ani", 20, -20, 0);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/fire/repeatedsmashex_effect.ani", -200, 0, 0);
					obj.sq_SendCreatePassiveObjectPacket(26060, 0, 170, -50, 0);
				}
			}
		}
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/shishenzhili/ap_mailun_shengguang.nut") == true)
		{
			local PObj = obj.getMyPassiveObject(24001, obj.getMyPassiveObjectCount(24001)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/light/quakearea_crashb.ani", -30, 0, 0);
					obj.sq_SendCreatePassiveObjectPacket(26061, 0, 40, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24014, obj.getMyPassiveObjectCount(24014)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local image = sq_CreateDrawOnlyObject(PObj,"character/priest/effect/animation/chakraofgod/light/throwweapon_weaponh3.ani",ENUM_DRAWLAYER_NORMAL,true);
					local imageAni = image.getCurrentAnimation();
					local size = obj.sq_GetIntData(50, 5);
					size = size.tofloat()/100.0;//
					imageAni.Proc();
					imageAni.setImageRateFromOriginal(size, size);
					imageAni.setAutoLayerWorkAnimationAddSizeRate(size);
					sq_moveWithParent(PObj, image);
					//local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/light/throwweapon_weaponh3.ani", 0, 0, 0);
					//sq_moveWithParent(PObj, Ani);//gen
				}
			}
			local PObj = obj.getMyPassiveObject(24015, obj.getMyPassiveObjectCount(24015)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/light/repeatedsmash_swingfinalc.ani", 20, -20, 0);
					obj.sq_SendCreatePassiveObjectPacket(26061, 0, 170, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24016, obj.getMyPassiveObjectCount(24016)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					obj.sq_SendCreatePassiveObjectPacket(26061, 0, 150, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24018, obj.getMyPassiveObjectCount(24018)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/light/antiairupper_a.ani", 170, 0, 0);
					obj.sq_SendCreatePassiveObjectPacket(26061, 0, -200, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24041, obj.getMyPassiveObjectCount(24041)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/light/groundcrash_smashfinalc.ani", -130, 0, 0);
					obj.sq_SendCreatePassiveObjectPacket(26061, 0, 130, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24036, obj.getMyPassiveObjectCount(24036)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/light/repeatedsmash_swingfinalc.ani", 20, -20, 0);
					obj.sq_SendCreatePassiveObjectPacket(26061, 0, 170, -50, 0);
				}
			}
			local PObj = obj.getMyPassiveObject(24037, obj.getMyPassiveObjectCount(24037)-1);//
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/light/repeatedsmash_swingfinalc.ani", 20, -20, 0);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "character/priest/effect/animation/chakraofgod/light/repeatedsmashex_effect.ani", -200, 0, 0);
					obj.sq_SendCreatePassiveObjectPacket(26061, 0, 170, -50, 0);
				}
			}
		}
	}
}


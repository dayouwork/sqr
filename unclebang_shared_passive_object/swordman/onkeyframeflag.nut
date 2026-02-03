//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////











function onKeyFrameFlag_po_swordman_shared(obj, flagIndex)
{
	if(!obj) return false;

	local id = obj.getVar("id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());



	switch(id)
	{
		case 15:
			switch(flagIndex)
			{
				case 10001:
					local skill_level = sq_GetSkillLevel(parentChr, 21);
					local stayTime = sq_GetLevelData(parentChr, 21, 0, skill_level);
					sq_SetPause(obj, PAUSETYPE_OBJECT, stayTime);
				break;
			}
		break;
		case 16:
			switch(flagIndex)
			{
				case 10001:
					local skill_level = sq_GetSkillLevel(parentChr, 21);
					local stayTime = sq_GetLevelData(parentChr, 21, 0, skill_level);
					sq_SetPause(obj, PAUSETYPE_OBJECT, stayTime);

					ICEWAVE_LIGHT_ANI_PATH <-[
					 "passiveobject/unclebang_shared_passive_object/swordman/animation/icewave/ice1add_eff_a.ani",
					 "passiveobject/unclebang_shared_passive_object/swordman/animation/icewave/ice2add_eff_a.ani",
					 "passiveobject/unclebang_shared_passive_object/swordman/animation/icewave/ice3add_eff_a.ani",
					 "passiveobject/unclebang_shared_passive_object/swordman/animation/icewave/ice4add_eff_a.ani",
					 "passiveobject/unclebang_shared_passive_object/swordman/animation/icewave/ice5add_eff_a.ani",
					 "passiveobject/unclebang_shared_passive_object/swordman/animation/icewave/ice6add_eff_a.ani",
					];
					local light_ani = sq_CreatePooledObject(sq_CreateAnimation("", ICEWAVE_LIGHT_ANI_PATH[sq_getRandom(0, 5)]), true);
					light_ani = sq_SetEnumDrawLayer(light_ani, ENUM_DRAWLAYER_NORMAL);
					light_ani.setCurrentPos(x, y, z);
					sq_AddObject(obj, light_ani, OBJECTTYPE_DRAWONLY, false);
					obj.getVar("aniobj").push_obj_vector(light_ani);
				break;
				case 10002:
					RemoveAllAnimation(obj);
				break;
			}
		break;
		case 17:
			switch(flagIndex)
			{
				case 10001:
					sq_SetMyShake(obj, 3, 200);
				break;
			}
		break;
		case 20:
			switch(flagIndex)
			{
				case 10001:
					if(obj.isMyControlObject())
					{
						sq_SetMyShake(obj, 10, 300);
					}
				break;
			}
		break;
		case 22:
			switch(flagIndex)
			{
				case 10001:
					local skill_level = sq_GetSkillLevel(parentChr, 100);
					local stayTime = sq_GetLevelData(parentChr, 100, 0, skill_level);
					sq_SetPause(obj, PAUSETYPE_OBJECT, stayTime);

					local skill = sq_GetSkill(parentChr, SKILL_FORCETHUNDERER);
					local forceThunderer = sq_GetSkillLevel(parentChr, SKILL_FORCETHUNDERER);
					if(forceThunderer > 0)
					{
						local light_ani = sq_CreatePooledObject(sq_CreateAnimation("", "passiveobject/character/swordman/animation/icewaveex/light_1.ani"), true);
						light_ani = sq_SetEnumDrawLayer(light_ani, ENUM_DRAWLAYER_NORMAL);
						light_ani.setCurrentPos(x, y, z);
						sq_AddObject(obj, light_ani, OBJECTTYPE_DRAWONLY, false);
						obj.getVar("aniobj").push_obj_vector(light_ani);
					}
				break;
				case 10002:
					obj.resetHitObjectList();
					RemoveAllAnimation(obj);
				break;
			}
		break;
			case 24:
			switch(flagIndex)
			{
				case 10001:
					sq_SetMyShake(obj, 12, 400);
				break;
			}
		break;
		case 25:
			local state = obj.getVar("state").get_vector(0);
			switch(state)
			{
				case 12:
					switch(flagIndex)
					{
						case 10001:
							local attackInfo = sq_GetCustomAttackInfo(obj, 19);
							sq_SetCurrentAttackInfo(obj, attackInfo);

							local pAttack = sq_GetCurrentAttackInfo(obj);
							local damage = parentChr.sq_GetBonusRateWithPassive(241, -1, 14, 1.0);
							sq_SetCurrentAttackBonusRate(pAttack, damage);
						break;
						case 10002:
							obj.resetHitObjectList();
							local attackInfo = sq_GetCustomAttackInfo(obj, 20);
							sq_SetCurrentAttackInfo(obj, attackInfo);

							local pAttack = sq_GetCurrentAttackInfo(obj);
							local damage = parentChr.sq_GetBonusRateWithPassive(241, -1, 15, 1.0);
							sq_SetCurrentAttackBonusRate(pAttack, damage);
						break;
						case 10003:
							obj.resetHitObjectList();
							local attackInfo = sq_GetCustomAttackInfo(obj, 20);
							sq_SetCurrentAttackInfo(obj, attackInfo);

							local pAttack = sq_GetCurrentAttackInfo(obj);
							local damage = parentChr.sq_GetBonusRateWithPassive(241, -1, 16, 1.0);
							sq_SetCurrentAttackBonusRate(pAttack, damage);
						break;
					}
				break;
				case 13:
					switch(flagIndex)
					{
						case 10001:
							local attackInfo = sq_GetCustomAttackInfo(obj, 19);
							sq_SetCurrentAttackInfo(obj, attackInfo);

							local pAttack = sq_GetCurrentAttackInfo(obj);
							local damage = parentChr.sq_GetBonusRateWithPassive(241, -1, 14, 1.0);
							sq_SetCurrentAttackBonusRate(pAttack, damage);
						break;
						case 10002:
							sq_SetMyShake(obj, 5, 200);
						break;
						case 10003:
							obj.resetHitObjectList();
							local attackInfo = sq_GetCustomAttackInfo(obj, 21);
							sq_SetCurrentAttackInfo(obj, attackInfo);

							local pAttack = sq_GetCurrentAttackInfo(obj);
							local damage = parentChr.sq_GetBonusRateWithPassive(241, -1, 16, 1.0);
							sq_SetCurrentAttackBonusRate(pAttack, damage);

							if(obj.isMyControlObject())
							{
								parentChr.sq_StartWrite();
								parentChr.sq_WriteDword(27);
								sq_SendCreatePassiveObjectPacketPos(obj, 24389, 0, x, y, z);
							}
						break;
					}
				break;
				case 15:
					switch(flagIndex)
					{
						case 10001:
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/soulcutter/soulcutter_normal.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/soulcutter/soulcutter_normal2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/soulcutter/soulcutter_dodge.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/soulcutter/soulcutter_dodge2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/soulcutter/soulcutter_dodge3.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
						break;
						case 10002:
							sq_flashScreen(obj, 140, 620, 140, 160, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
						break;
						case 10003:
							local attackInfo = sq_GetCustomAttackInfo(obj, 22);
							sq_SetCurrentAttackInfo(obj, attackInfo);

							local pAttack = sq_GetCurrentAttackInfo(obj);
							local damage = parentChr.sq_GetBonusRateWithPassive(241, -1, 17, 0.5);
							sq_SetCurrentAttackBonusRate(pAttack, damage);
						break;
						case 10004:
							local pAni = obj.getCurrentAnimation();
							sq_AddAttackBox(pAni, -500, -500, 0, 1000, 1000, 500);
							local attackInfo = sq_GetCustomAttackInfo(obj, 22);
							sq_SetCurrentAttackInfo(obj, attackInfo);

							local pAttack = sq_GetCurrentAttackInfo(obj);
							local damage = parentChr.sq_GetBonusRateWithPassive(241, -1, 17, 1.0);
							sq_SetCurrentAttackBonusRate(pAttack, damage);
						break;
						case 10005:
							local pAni = obj.getCurrentAnimation();
							sq_ClearAttackBox(pAni);
						break;
					}
				break;
				case 20:
					switch(flagIndex)
					{
						case 10001:
							sq_SetMyShake(obj, 5, 200);
							sq_flashScreen(obj, 10, 70, 10, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_kazan_shock2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_kazan_circle2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_kazan_shock1.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
						break;
					}
				break;
				case 21:
					switch(flagIndex)
					{
						case 10001:
							sq_SetMyShake(obj, 5, 200);
							sq_flashScreen(obj, 10, 70, 10, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_bremen_shock2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_bremen_circle2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_bremen_shock1.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
						break;
					}
				break;
				case 22:
					switch(flagIndex)
					{
						case 10001:
							sq_SetMyShake(obj, 5, 200);
							sq_flashScreen(obj, 10, 70, 10, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_saya_shock2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_saya_circle2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_saya_shock1.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
						break;
					}
				break;
				case 23:
					switch(flagIndex)
					{
						case 10001:
							sq_SetMyShake(obj, 5, 200);
							sq_flashScreen(obj, 10, 70, 10, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_rasa_shock2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_rasa_circle2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_rasa_shock1.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
						break;
					}
				break;
				case 24:
					switch(flagIndex)
					{
						case 10001:
							sq_SetMyShake(obj, 5, 200);
							sq_flashScreen(obj, 10, 70, 10, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_rasa_shock2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_rasa_circle2.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/zig/scream/scream_rasa_shock1.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
						break;
					}
				break;
			}
		break;
		case 26:
			switch(flagIndex)
			{
				case 10001:
					sq_SetMyShake(obj, 2, 200);
					als_ani(obj, "passiveobject/actionobject/monster/zig/animation/stonefall01_dodge.ani", 0, 0, 0, 0, 100, 0, 2, 1.0);
					als_ani(obj, "passiveobject/actionobject/monster/zig/animation/tombstone_wave.ani", 0, 0, 0, 0, 100, 0, 2, 1.0);
				break;
			}
		break;
	}
	return true;
}




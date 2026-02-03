//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////

function setState_po_thief_shared_rogue(obj, state, datas) {
	if (!obj) return;

	local type = obj.getVar("type").get_vector(0);
	local id = obj.getVar("id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());

	switch (type) {
		case 1:
			switch (id) {
				case 4:
					switch (state){
						case 10:
							obj.getVar("state").clear_vector();
							obj.getVar("state").push_vector(10);
							local hitbleed_level =obj.getVar("hitbleed").get_vector(0);
							
							if(hitbleed_level>0){
								local aniSpeed = obj.getVar("aniSpeed").get_vector(0);
								local ani = sq_CreateAnimation("", "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/hurricane_ex_start_body.ani"); 
								obj.setCurrentAnimation(ani);
								ani.setSpeedRate(aniSpeed.tofloat());
								
								local size = 1.0;
								local sizeRate = obj.getVar("size").get_vector(0);
								sizeRate = sizeRate.tofloat() / 100.0;
								ani.setImageRateFromOriginal(size * sizeRate, size * sizeRate);
								ani.setAutoLayerWorkAnimationAddSizeRate(size * sizeRate);
								sq_SetAttackBoundingBoxSizeRate(ani, size * sizeRate, size * sizeRate, size * sizeRate);
							}
							print("hurricane start");
						break;
						case 11:
							obj.getVar("state").clear_vector();
							obj.getVar("state").push_vector(11);
							local hitbleed_level =obj.getVar("hitbleed").get_vector(0);
							local aniSpeed = obj.getVar("aniSpeed").get_vector(0);
							
							local aniPath=hitbleed_level>0 ? "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/hurricane_ex_loop_body.ani" : "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/hurricaneloop_blue.ani";
							local ani = sq_CreateAnimation("", aniPath); 
							obj.setCurrentAnimation(ani);
							ani.setSpeedRate(aniSpeed.tofloat());
							
							local bonusRate=obj.getVar("bonusRate").get_vector(0);
							local attackInfo = sq_GetCustomAttackInfo(obj, 4);
							local attackRate = parentChr.sq_GetBonusRateWithPassive(SKILL_THIEF_HURRICANE, -1, 0, bonusRate.tofloat()/100.0);
							sq_SetCurrentAttackBonusRate(attackInfo, attackRate);
							sq_SetCurrentAttackInfo(obj, attackInfo);
							
							local size = 1.0;
							local sizeRate = obj.getVar("size").get_vector(0);
							sizeRate = sizeRate.tofloat() / 100.0;
							ani.setImageRateFromOriginal(size * sizeRate, size * sizeRate);
							ani.setAutoLayerWorkAnimationAddSizeRate(size * sizeRate);
							sq_SetAttackBoundingBoxSizeRate(ani, size * sizeRate, size * sizeRate, size * sizeRate);
							
							local attackGap=obj.getVar("attackGap").get_vector(0);
							obj.setTimeEvent(0, attackGap, 0 , false);
							
							obj.getVar("loopClock").clear_ct_vector();
							obj.getVar("loopClock").push_ct_vector();
							local clock = obj.getVar("loopClock").get_ct_vector(0);
							clock.Reset();
							clock.Start(10000,0);
							obj.sq_PlaySound("TFHURRICANE_LOOP");
							print("hurricane loop");
						break;
						case 12:
							obj.getVar("state").clear_vector();
							obj.getVar("state").push_vector(12);
							local hitbleed_level =obj.getVar("hitbleed").get_vector(0);
							
							if(hitbleed_level>0){
								local size = obj.getVar("size").get_vector(0);
								local aniSpeed = obj.getVar("aniSpeed").get_vector(0);
								THals_ani(parentChr, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/110lvitem/hurricane/105lvequipmenthurricaneendfront_00.ani", 0, 0, 0,size, aniSpeed.tofloat()/100.0, 0, 1, 1);
								THals_ani(parentChr, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/110lvitem/hurricane/105lvequipmenthurricaneendback_00.ani", 0, 0, 0,size, aniSpeed.tofloat()/100.0, 0, 1, 1);
							}
							if (obj.isMyControlObject()) {
								sq_SendDestroyPacketPassiveObject(obj);
							}
							print("hurricane end");
						break;
						case 13:
							obj.getVar("state").clear_vector();
							obj.getVar("state").push_vector(13);
							local hitbleed_level =obj.getVar("hitbleed").get_vector(0);
							local aniSpeed = obj.getVar("aniSpeed").get_vector(0);
							
							local aniPath=hitbleed_level>0 ? "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/hurricane_ex_hitend_body.ani" : "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/hurricaneloop_blue.ani";
							local ani =  sq_CreateAnimation("", aniPath); 
							obj.setCurrentAnimation(ani);
							ani.setSpeedRate(aniSpeed.tofloat());
							
							local size = 1.0;
							local sizeRate = obj.getVar("size").get_vector(0);
							sizeRate = sizeRate.tofloat() / 100.0;
							ani.setImageRateFromOriginal(size * sizeRate, size * sizeRate);
							ani.setAutoLayerWorkAnimationAddSizeRate(size * sizeRate);
							sq_SetAttackBoundingBoxSizeRate(ani, size * sizeRate, size * sizeRate, size * sizeRate);
							
							if(hitbleed_level>0){
								THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/110lvitem/hitend/105lvequipmenthurricanehitend_07.ani", 0, 0, 0,sizeRate*100.0, aniSpeed.tofloat()/100.0, 0, 0, 1);
								THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/110lvitem/hitend/105lvequipmenthurricanehitend_08.ani", 0, 0, 0,sizeRate*100.0, aniSpeed.tofloat()/100.0, 0, 0, 1);
								THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/effect/110lvitem/hitend/105lvequipmenthurricanehitend_00.ani", 0, 0, 0,sizeRate*100.0, aniSpeed.tofloat()/100.0, 0, 0, 1);
							}
							
							obj.sq_PlaySound("TFHURRICANE_LOOP");
							
							local bonusRate=obj.getVar("bonusRate").get_vector(0);
							local hitEndUpForce=obj.getVar("hitEndUpForce").get_vector(0);
							local damageBonus = sq_GetLevelData(parentChr, 9, 9+parentChr.getVar("hitEndCount").getInt(0), sq_GetSkillLevel(parentChr, 9))/100.0;
							if(hitbleed_level>0){
								local lastTime=obj.getVar("lastTime").get_vector(0);
								local hitendRiseTime=obj.getVar("hitendRiseTime").get_vector(0);
								local attackGap=obj.getVar("attackGap").get_vector(0);
								local clock=obj.getVar("loopClock").get_ct_vector(0);
								local currentT=clock.Get();
								local restT=currentT>=lastTime ? 0 : lastTime-currentT;
								local normalAtRate=sq_GetLevelData(parentChr, SKILL_THIEF_HURRICANE, 0, sq_GetSkillLevel(parentChr, SKILL_THIEF_HURRICANE));
								local hitendAtRate=sq_GetLevelData(parentChr, SKILL_THIEF_HURRICANE, 1, sq_GetSkillLevel(parentChr, SKILL_THIEF_HURRICANE));
								local knifeAtRate=sq_GetLevelData(parentChr, SKILL_DEATHHURRICANE, 0, sq_GetSkillLevel(parentChr, SKILL_DEATHHURRICANE));
								bonusRate=damageBonus+bonusRate.tofloat()/100.0+((normalAtRate+knifeAtRate).tofloat()*(restT.tofloat()/attackGap.tofloat()))/(hitendAtRate.tofloat()*(hitendRiseTime.tofloat()/attackGap.tofloat()));
							}else{
								bonusRate=bonusRate.tofloat()/100.0+damageBonus;
							}
							
							local attackInfo = sq_GetCustomAttackInfo(obj, 5);
							local attackRate = parentChr.sq_GetBonusRateWithPassive(SKILL_THIEF_HURRICANE, -1, 1, bonusRate);
							sq_SetCurrentAttackBonusRate(attackInfo, attackRate);
							sq_SetCurrentAttacknUpForce(attackInfo, hitEndUpForce);
							sq_SetCurrentAttackInfo(obj, attackInfo);
							hitEndCountDecrease(parentChr);
							
							local attackGap=obj.getVar("attackGap").get_vector(0);
							obj.setTimeEvent(0, attackGap, 0 , false);
							print("hurricane hitend");
						break;
					}
				break;
				case 10:
					switch (state){
						case 10:
							obj.getVar("state").clear_vector();
							obj.getVar("state").push_vector(10);
							
							local hitbleed_level =obj.getVar("hitbleed").get_vector(0);
							if(hitbleed_level==0){
								local pAni = parentChr.getCurrentAnimation();
								local speed_delay = pAni.getDelaySum(false);
								
								obj.getVar("totalTime").clear_vector();
								obj.getVar("totalTime").push_vector((speed_delay.tofloat()/4*3).tointeger());
							}
							
							local aniSpeed = obj.getVar("aniSpeed").get_vector(0);
							THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/chainsaw/rollingweaponeffect0.ani", 100, 0, 80,100.0, aniSpeed.tofloat()/100.0, 0, 0, 1);
						break;
						case 11:
							obj.getVar("state").clear_vector();
							obj.getVar("state").push_vector(11);
							
							local hitbleed_level =obj.getVar("hitbleed").get_vector(0);
							if(hitbleed_level==0){
								local pAni = parentChr.getCurrentAnimation();
								local speed_delay = pAni.getDelaySum(false);
								
								obj.getVar("totalTime").clear_vector();
								obj.getVar("totalTime").push_vector((speed_delay.tofloat()/4*3).tointeger());
							}
							
							removeAni(obj);
							local aniSpeed = obj.getVar("aniSpeed").get_vector(0);
							THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/chainsaw/rollingweaponeffect0.ani", 0, 40, 70,100.0, aniSpeed.tofloat()/100.0, 0, 0, 1);
						break;
						case 12:
							obj.getVar("state").clear_vector();
							obj.getVar("state").push_vector(12);
							
							local pAni = parentChr.getCurrentAnimation();
							local speed_delay = pAni.getDelaySum(false);
							obj.getVar("totalTime").clear_vector();
							obj.getVar("totalTime").push_vector((speed_delay.tofloat()/4*3).tointeger());
							
							removeAni(obj);
							local aniSpeed = obj.getVar("aniSpeed").get_vector(0);
							THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/chainsaw/rollingweaponeffect0.ani", 80, 0, 10,100.0, aniSpeed.tofloat()/100.0, 0, 0, 1);
						break;
						case 13:
							obj.getVar("state").clear_vector();
							obj.getVar("state").push_vector(13);
							
							local pAni = parentChr.getCurrentAnimation();
							local speed_delay = pAni.getDelaySum(false);
							obj.getVar("totalTime").clear_vector();
							obj.getVar("totalTime").push_vector((speed_delay.tofloat()/2).tointeger());
							
							removeAni(obj);
							local aniSpeed = obj.getVar("aniSpeed").get_vector(0);
							THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/chainsaw/rollingweaponeffect0.ani", -20, 0, 120,100.0, aniSpeed.tofloat()/100.0, 0, 0, 1);
						break;
					}
				break;
			}
		break;
	}
}
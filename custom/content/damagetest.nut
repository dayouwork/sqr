DAMAGE_TEST <- [0,0,0,0,0,0,0];

function drawCustomUI_DamageTest(obj)
{
	local stage = sq_GetGlobaludpModuleStage();
	if(!stage) return false;
	local dungeon = sq_GetDungeonByStage(stage);
	if(!dungeon) return false;

	local dungeonIndex = sq_GetDuegonIndex(dungeon);
	local mapIndex = sq_GetMapIndex(stage);
	if(dungeonIndex == 6002 && mapIndex == 18502)
	{
		local x = 1;
		local y = 0;
		local Back = obj.getVar().GetAnimationMap("Back", "sqr/custom/ani/damagetest/back.ani");
		sq_DrawSpecificFrame(Back, x, y, false, 0, false, 1.0);

		local Monster = isMonsterObjectCorrect(obj, 56924);
		DamageTestMonsterAppendage(Monster);
		local Company = obj.getVar("DamageValueCompany").getInt(0);
		local Value = Monster.getVar("Damage_Test").getInt(0);
		if(Value >= 0) {
			DrawDamageTestNumbers(obj, Value, x + 165 + DAMAGE_TEST[0], y + 49);
			if(Value >= 999999999) {
				local ValueNew = Value - 999999999;
				Monster.getVar("Damage_Test").setInt(0, ValueNew);
				obj.getVar("DamageValueCompany").setInt(0, Company + 10);
			}
		}
		if(Company >= 0) {
			DrawDamageTestNumbers(obj, Company, x + 165 + DAMAGE_TEST[1], y + 27);
		}
		GeNumberDeviationPos(Value);
		YiNumberDeviationPos(Company);

		if(!DAMAGE_TEST[4]) {
			local SpeedButton = DamageTest(obj, "DamageTestSpeed", IMouse, x + 175, y + 75, 82, 24);
			SpeedButton.setButtonAni("sqr/custom/ani/damagetest/button4.ani", 82, 24);
			SpeedButton.drawButtonImage();
			if(SpeedButton.isActive() && DAMAGE_TEST[4] == 0)
				DAMAGE_TEST[4] = 1;
		} else if(DAMAGE_TEST[4]) {
			local SpeedButton = DamageTest(obj, "DamageTestSpeed", IMouse, x + 175, y + 75, 82, 24);
			SpeedButton.setButtonAni("sqr/custom/ani/damagetest/button5.ani", 82, 24);
			SpeedButton.drawButtonImage();
			if(SpeedButton.isActive() && DAMAGE_TEST[4] == 1)
				DAMAGE_TEST[4] = 0;
		}

		if(!DAMAGE_TEST[5]) {
			local CriticalButton = DamageTest(obj, "DamageTestCritical", IMouse, x + 280, y + 75, 82, 24);
			CriticalButton.setButtonAni("sqr/custom/ani/damagetest/button6.ani", 82, 24);
			CriticalButton.drawButtonImage();
			if(CriticalButton.isActive() && DAMAGE_TEST[5] == 0)
				DAMAGE_TEST[5] = 1;
		} else if(DAMAGE_TEST[5]) {
			local CriticalButton = DamageTest(obj, "DamageTestCritical", IMouse, x + 280, y + 75, 82, 24);
			CriticalButton.setButtonAni("sqr/custom/ani/damagetest/button7.ani", 82, 24);
			CriticalButton.drawButtonImage();
			if(CriticalButton.isActive() && DAMAGE_TEST[5] == 1)
				DAMAGE_TEST[5] = 0;
		}

		local ResetButton = DamageTest(obj, "DamageTestReset", IMouse, x + 95, y + 75, 59, 24);
		ResetButton.setButtonAni("sqr/custom/ani/damagetest/button3.ani", 59, 24);
		ResetButton.drawButtonImage();
		if(ResetButton.isActive()) {
			obj.getVar("damagetestnew").setBool(0,false);
			obj.getVar("damagetestex").setBool(0,false);
			Monster.getVar("Damage_Test").setInt(0, 0);
			obj.getVar("DamageValueCompany").setInt(0, 0);
			DamageTestResetCoolTime(obj);
			DAMAGE_TEST[4] = 0;
			DAMAGE_TEST[5] = 0;
		}

		if(DAMAGE_TEST[2] == 0)
		{
			local timer = obj.getVar("damagetest").get_ct_vector(0);
			local StartButton = DamageTest(obj, "DamageTestStart", IMouse, x + 15, y + 75, 59, 24);
			StartButton.setButtonAni("sqr/custom/ani/damagetest/button1.ani", 59, 24);
			StartButton.drawButtonImage();
			if(StartButton.isActive())
			{
				timer = obj.getVar("damagetest").get_ct_vector(0);
				timer.Reset();
				timer.Start(10000,0);
				
				obj.getVar("damagetestex").setBool(0,false);
				obj.getVar("damagetestnew").setBool(0,true);
				Monster.getVar("Damage_Test").setInt(0, 0);
				obj.getVar("DamageValueCompany").setInt(0, 0);
				DamageTestResetCoolTime(obj);
			}
			if(obj.getVar("damagetestnew").getBool(0))
			{
				local currentT = timer.Get();
				//print("DamageTestTime : " + currentT);
				if(currentT <= 3500)
				{
					Monster.getVar("onApplyHpDamage").setBool(0,true);
					if(currentT >= 0 && currentT <= 1000)
					{
						local time3 = obj.getVar().GetAnimationMap("time3", "sqr/custom/ani/damagetest/time3.ani");
						sq_AnimationProc(time3);
						sq_drawCurrentFrame(time3, x + 80, y + 80, false);
					}
					if(currentT >= 1000 && currentT <= 2000)
					{
						local time2 = obj.getVar().GetAnimationMap("time2", "sqr/custom/ani/damagetest/time2.ani");
						sq_AnimationProc(time2);
						sq_drawCurrentFrame(time2, x + 80, y + 80, false);
					}
					if(currentT >= 2000 && currentT <= 3000)
					{
						local time1 = obj.getVar().GetAnimationMap("time1", "sqr/custom/ani/damagetest/time1.ani");
						sq_AnimationProc(time1);
						sq_drawCurrentFrame(time1, x + 80, y + 80, false);
					}
					if(currentT >= 3000 && currentT <= 3500)
					{
						local fight = obj.getVar().GetAnimationMap("fight", "sqr/custom/ani/damagetest/fight.ani");
						sq_AnimationProc(fight);
						sq_drawCurrentFrame(fight, x + 80, y + 80, false);
					}
					if(currentT >= 0 && currentT <= 50)
					{
						obj.sq_PlaySound("HK1_COUNT_3");
					}
					if(currentT >= 1000 && currentT <= 1050)
					{
						obj.sq_PlaySound("HK1_COUNT_2");
					}
					if(currentT >= 2000 && currentT <= 2050)
					{
						obj.sq_PlaySound("HK1_COUNT_1");
					}
					if(currentT >= 3000 && currentT <= 3050)
					{
						obj.sq_PlaySound("HK1_FIGHT");
					}
				}
				if(currentT > 3500)
				{
					Monster.getVar("onApplyHpDamage").setBool(0,false);
					obj.getVar("damagetestnew").setBool(0,false);
					obj.getVar("damagetestex").setBool(0,true);
					
					timer = obj.getVar("damagetest").get_ct_vector(0);
					timer.Reset();
					timer.Start(10000,0);
				}
			}
			else if(obj.getVar("damagetestex").getBool(0))
			{
				local backex = obj.getVar().GetAnimationMap("backex", "sqr/custom/ani/damagetest/number/back.ani");
				sq_AnimationProc(backex);
				sq_drawCurrentFrame(backex, 159, 0, false);

				local diannew = obj.getVar().GetAnimationMap("diannew", "sqr/custom/ani/damagetest/number/dian.ani");
				sq_AnimationProc(diannew);
				sq_drawCurrentFrame(diannew, 706, 368, false);

				local dianex = obj.getVar().GetAnimationMap("dianex", "sqr/custom/ani/damagetest/number/dianex.ani");
				sq_AnimationProc(dianex);
				sq_drawCurrentFrame(dianex, 748, 368, false);

				local currentT = timer.Get();
				local TimeNew = 30000;
				TimeNew = TimeNew - currentT;

				DamageTestResetTimerNumber(obj, (TimeNew / 10) % 60, 780, 366);
				DamageTestResetTimerNumber(obj, (TimeNew / 1000) % 60, 732, 366);
				DamageTestResetTimerNumber(obj, (TimeNew / 1000) / 60, 690, 366);

				if(TimeNew <= 0)
				{
					local Company = obj.getVar("DamageValueCompany").getInt(0);
					local Value = Monster.getVar("Damage_Test").getInt(0);
					Monster.getVar("Damage_Test").setInt(0, Value);
					obj.getVar("DamageValueCompany").setInt(0, Company);

					obj.sq_IntVectClear();
					obj.sq_IntVectPush(1);
					obj.sq_IntVectPush(1);
					obj.sq_IntVectPush(3000);
					obj.sq_AddSetStatePacket(STATE_JUMP, STATE_PRIORITY_IGNORE_FORCE, true);

					obj.getVar("damagetestex").setBool(0,false);
				}
			}
		}

		if(!CNSquirrelAppendage.sq_IsAppendAppendage(obj, "custom/monster_blood/ap_character_damagetest.nut") )
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 198, false, 
				"custom/monster_blood/ap_character_damagetest.nut", true);
		}
	}
}

function DamageTestResetCoolTime(obj)
{
	for (local i = 0; i < 255; ++i)
		obj.endSkillCoolTime(i);
	return;
}
function isMonsterObjectCorrect(obj, MonsterId)
{
	local ObjectManager = obj.getObjectManager(); 
	for(local i = 0; i < ObjectManager.getCollisionObjectNumber(); i++) {
		local object = ObjectManager.getCollisionObject(i); 
		if(object && object.isObjectType(OBJECTTYPE_MONSTER) 
		&& object.getCollisionObjectIndex() == MonsterId) {
			local activeobject = sq_GetCNRDObjectToActiveObject(object); 
			return activeobject;
		}
	}
	return null;
}

function DamageTestMonsterAppendage(obj)
{
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(obj, "custom/monster_blood/ap_character_damagetest.nut") )
	{
		local Appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, -1, false, 
		"custom/monster_blood/ap_monster_damagetest.nut", true);
	}
}

function DrawDamageTestNumbers(obj, value, x, y)
{
	local num = value;
	local dian1pos = 5;
	local dian2pos = 12;
	local DamageTestPos = 0;
	if (num > 999999999)
		num = 999999999;
	local dian = obj.getVar().GetAnimationMap("dian", "sqr/custom/ani/monsterhpratenumber/dian.ani");
	local dianex = obj.getVar().GetAnimationMap("dian", "sqr/custom/ani/monsterhpratenumber/dian.ani");

	if(num >= 0) {
		local num_1 = DamageTestNumberAni(obj,num % 10);
		sq_AnimationProc(num_1);
		sq_drawCurrentFrame(num_1, x, y, false);
	}
	if(num >= 10) {
		local num_2 = DamageTestNumberAni(obj,(num / 10) % 10);
		sq_AnimationProc(num_2);
		sq_drawCurrentFrame(num_2, x - 18, y, false);
	}
	if(num >= 100) {
		local num_3 = DamageTestNumberAni(obj,(num / 100) % 10);
		sq_AnimationProc(num_3);
		sq_drawCurrentFrame(num_3, x - 36, y, false);
	}
	if(num >= 1000) {
		sq_AnimationProc(dian);
		sq_drawCurrentFrame(dian, x - 44, y, false);
		local num_4 = DamageTestNumberAni(obj,(num / 1000) % 10);
		sq_AnimationProc(num_4);
		sq_drawCurrentFrame(num_4, x - dian1pos - 54, y, false);
	}
	if (num >= 10000) {
		local num_5 = DamageTestNumberAni(obj,(num / 10000) % 10);
		sq_AnimationProc(num_5);
		sq_drawCurrentFrame(num_5, x - dian1pos - 72, y, false);
	}
	if (num >= 100000) {
		local num_6 = DamageTestNumberAni(obj,(num / 100000) % 10);
		sq_AnimationProc(num_6);
		sq_drawCurrentFrame(num_6, x - dian1pos - 90, y, false);
	}
	if (num >= 1000000) {
		sq_AnimationProc(dianex);
		sq_drawCurrentFrame(dianex, x - 103, y, false);
		local num_7 = DamageTestNumberAni(obj,(num / 1000000) % 10);
		sq_AnimationProc(num_7);
		sq_drawCurrentFrame(num_7, x - dian2pos - 108, y, false);
	}
	if (num >= 10000000) {
		local num_8 = DamageTestNumberAni(obj,(num / 10000000) % 10);
		sq_AnimationProc(num_8);
		sq_drawCurrentFrame(num_8, x - dian2pos - 126, y, false);
	}
	if (num >= 100000000) {
		local num_9 = DamageTestNumberAni(obj,(num / 100000000) % 10);
		sq_AnimationProc(num_9);
		sq_drawCurrentFrame(num_9, x - dian2pos - 144, y, false);
	}
}

function DamageTestResetTimerNumber(obj,num,x,y)
{
	local ge = num % 10;
	local shi = num / 10;

	local image1 = DamageTestCountDownNumberAni(obj,shi);
	local image2 = DamageTestCountDownNumberAni(obj,ge);

	sq_AnimationProc(image1);
	sq_drawCurrentFrame(image1,x - 15, y, false);
	sq_AnimationProc(image2);
	sq_drawCurrentFrame(image2,x, y, false);
}

function DamageTestNumberAni(obj, num)
{
	local numImage = null;
	local sq_var = obj.getVar();
	if (num == 0) {
		numImage = sq_var.GetAnimationMap("hprate0", "sqr/custom/ani/monsterhpratenumber/0.ani");
	} else if (num == 1) {
		numImage = sq_var.GetAnimationMap("hprate1", "sqr/custom/ani/monsterhpratenumber/1.ani");
	} else if (num == 2) {
		numImage = sq_var.GetAnimationMap("hprate2", "sqr/custom/ani/monsterhpratenumber/2.ani");
	} else if (num == 3) {
		numImage = sq_var.GetAnimationMap("hprate3", "sqr/custom/ani/monsterhpratenumber/3.ani");
	} else if (num == 4) {
		numImage = sq_var.GetAnimationMap("hprate4", "sqr/custom/ani/monsterhpratenumber/4.ani");
	} else if (num == 5) {
		numImage = sq_var.GetAnimationMap("hprate5", "sqr/custom/ani/monsterhpratenumber/5.ani");
	} else if (num == 6) {
		numImage = sq_var.GetAnimationMap("hprate6", "sqr/custom/ani/monsterhpratenumber/6.ani");
	} else if (num == 7) {
		numImage = sq_var.GetAnimationMap("hprate7", "sqr/custom/ani/monsterhpratenumber/7.ani");
	} else if (num == 8) {
		numImage = sq_var.GetAnimationMap("hprate8", "sqr/custom/ani/monsterhpratenumber/8.ani");
	} else if (num == 9) {
		numImage = sq_var.GetAnimationMap("hprate9", "sqr/custom/ani/monsterhpratenumber/9.ani");
	}
	return numImage;
}

function DamageTestCountDownNumberAni(obj, num)
{
	local numImage = null;
	local sq_var = obj.getVar();
	if (num == 0) {
		numImage = sq_var.GetAnimationMap("CountDown0", "sqr/custom/ani/damagetest/number/0.ani");
	} else if (num == 1) {
		numImage = sq_var.GetAnimationMap("CountDown1", "sqr/custom/ani/damagetest/number/1.ani");
	} else if (num == 2) {
		numImage = sq_var.GetAnimationMap("CountDown2", "sqr/custom/ani/damagetest/number/2.ani");
	} else if (num == 3) {
		numImage = sq_var.GetAnimationMap("CountDown3", "sqr/custom/ani/damagetest/number/3.ani");
	} else if (num == 4) {
		numImage = sq_var.GetAnimationMap("CountDown4", "sqr/custom/ani/damagetest/number/4.ani");
	} else if (num == 5) {
		numImage = sq_var.GetAnimationMap("CountDown5", "sqr/custom/ani/damagetest/number/5.ani");
	} else if (num == 6) {
		numImage = sq_var.GetAnimationMap("CountDown6", "sqr/custom/ani/damagetest/number/6.ani");
	} else if (num == 7) {
		numImage = sq_var.GetAnimationMap("CountDown7", "sqr/custom/ani/damagetest/number/7.ani");
	} else if (num == 8) {
		numImage = sq_var.GetAnimationMap("CountDown8", "sqr/custom/ani/damagetest/number/8.ani");
	} else if (num == 9) {
		numImage = sq_var.GetAnimationMap("CountDown9", "sqr/custom/ani/damagetest/number/9.ani");
	}
	return numImage;
}

function YiNumberDeviationPos(Value)
{
	if(Value >= 0) {
		DAMAGE_TEST[1] = 0;
	}
	if(Value >= 10) {
		DAMAGE_TEST[1] = 18;
	}
	if(Value >= 100) {
		DAMAGE_TEST[1] = 36;
	}
	if(Value >= 1000) {
		DAMAGE_TEST[1] = 54 + 5;
	}
	if(Value >= 10000) {
		DAMAGE_TEST[1] = 72 + 5;
	}
	if(Value >= 100000) {
		DAMAGE_TEST[1] = 90 + 5;
	}
	if(Value >= 1000000) {
		DAMAGE_TEST[1] = 108 + 12;
	}
	if(Value >= 10000000) {
		DAMAGE_TEST[1] = 126 + 12;
	}
	if(Value >= 100000000) {
		DAMAGE_TEST[1] = 144 + 12;
	}
}

function GeNumberDeviationPos(Value)
{
	if(Value >= 0) {
		DAMAGE_TEST[0] = 0;
	}
	if(Value >= 10) {
		DAMAGE_TEST[0] = 18;
	}
	if(Value >= 100) {
		DAMAGE_TEST[0] = 36;
	}
	if(Value >= 1000) {
		DAMAGE_TEST[0] = 54 + 5;
	}
	if(Value >= 10000) {
		DAMAGE_TEST[0] = 72 + 5;
	}
	if(Value >= 100000) {
		DAMAGE_TEST[0] = 90 + 5;
	}
	if(Value >= 1000000) {
		DAMAGE_TEST[0] = 108 + 12;
	}
	if(Value >= 10000000) {
		DAMAGE_TEST[0] = 126 + 12;
	}
	if(Value >= 100000000) {
		DAMAGE_TEST[0] = 144 + 12;
	}
}

class DamageTest
{
	obj = null;
	buttonName = null;
	IMouse = null;
	x = null;
	y = null;
	width = null;
	length = null;
	aniFileName = null;
	aniWidth = null;
	aniLength = null;
	nameAniFileName = null;
	nameAniWidth = null;
	nameAniLength = null;
	alpha = null;
	constructor(gObj, gButtonName, gIMouse, gX, gY, gWidth, gLength)
	{
		obj = gObj;
		buttonName = gButtonName;
		IMouse = gIMouse;
		x = gX;
		y = gY;
		width = gWidth;
		length = gLength;
	}
	function setButtonAni(gAniFileName, gAniWidth, gAnilength)
	{
		aniFileName = gAniFileName;
		aniWidth = gAniWidth;
		aniLength = gAnilength;
	}
	function setButtonNameAni(gNameAniFileName, gNameAniWidth, gNameAnilength)
	{
		nameAniFileName = gNameAniFileName;
		nameAniWidth = gNameAniWidth;
		nameAniLength = gNameAnilength;
	}
	function drawButtonImage()
	{
		if(aniFileName != null)
		{
			local buttonAni = sq_CreateAnimation("",aniFileName);
			if(alpha == null)
				alpha = 255;
			buttonAni.setRGBA(255, 255, 255, alpha);
			buttonAni.setImageRateFromOriginal(width.tofloat() / aniWidth.tofloat(), length.tofloat() / aniLength.tofloat());
			if(isInRect())
			{
				local pEffectType = buttonAni.GetCurrentFrame().GetGraphicEffect();
				if(pEffectType != GRAPHICEFFECT_DODGE)
					buttonAni.setEffectLayer(true, GRAPHICEFFECT_DODGE, false, sq_RGB(0, 0, 255), sq_ALPHA(155), true, true);
			}
			if(!isDown())
				buttonAni.setCurrentFrameWithChildLayer(0);
			else if(isDown())
				buttonAni.setCurrentFrameWithChildLayer(1);
			sq_AnimationProc(buttonAni);
			sq_drawCurrentFrame(buttonAni, x, y, true);
		}
		if(nameAniFileName != null)
		{
			local nameAni = sq_CreateAnimation("",nameAniFileName);
			if(alpha == null)
				alpha = 255;
			nameAni.setRGBA(255, 255, 255, alpha);
			nameAni.setImageRateFromOriginal(width.tofloat() / nameAniWidth.tofloat(), length.tofloat() / nameAniLength.tofloat());
			sq_AnimationProc(nameAni);
			sq_drawCurrentFrame(nameAni, x, y, true);
		}
	}
	function isInRect()
	{
		local mouseX = IMouse.GetXPos();
		local mouseY = IMouse.GetYPos();
		if(sq_IsIntersectRect(mouseX, mouseY, 5, 5, x, y, width, length))
			return true;
		return false;
	}
	function isDown()
	{
		if(isInRect() && IMouse.IsLBDown())
		{
			obj.getVar(buttonName).setBool(0,true);
			return true;
		}
		return false;
	}
	function isActive()
	{
		if(isInRect() && IMouse.IsLBUp() && obj.getVar(buttonName).getBool(0))
		{
			obj.getVar(buttonName).setBool(0,false);
			return true;
		}
		return false;
	}
}





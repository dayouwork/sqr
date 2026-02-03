

function onProcCon_guiyinzhu(obj)
{
	if(!obj) return;
	local skill_level = sq_GetSkillLevel(obj, SKILL_FORCETHUNDERER);
	if(skill_level >0)
	{
			//ReflectGuard
			local PObj = obj.getMyPassiveObject(20032, obj.getMyPassiveObjectCount(20032)-1);
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local image = sq_CreateDrawOnlyObject(PObj,"passiveobject/character/swordman/animation/reflectguardbead/light_2.ani",ENUM_DRAWLAYER_NORMAL,true);
					local imageAni = image.getCurrentAnimation();
					local size = sq_GetLevelData(obj, 2, 2, sq_GetSkillLevel(obj, 2));
					local wavemark=obj.sq_GetIntData(47,2);
					local wavemark_bonus=sq_GetLevelData(obj,2, 6, sq_GetSkillLevel(obj, 2));
					size = (size.tofloat()+wavemark.tofloat()*wavemark_bonus.tofloat())/ 2000.0;
					imageAni.Proc();
					imageAni.setImageRateFromOriginal(size, size);
					imageAni.setAutoLayerWorkAnimationAddSizeRate(size);
					sq_moveWithParent(PObj, image);
				}
			}
			//VaneSlash
			local PObj = obj.getMyPassiveObject(20022, obj.getMyPassiveObjectCount(20022)-1);
			if(PObj && PObj.getVar("flag").size_vector() == 0)
			{
				if(PObj.isMyControlObject())
				{
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local dark_ani=PObj.getCurrentAnimation();
					dark_ani.setRGBA(255, 255, 255, 0);
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, "passiveobject/character/swordman/animation/vaneslash_light/vaneslash.ani", 0, 0, 0);
					sq_moveWithParent(PObj, Ani);
				}
			}
			//icewave
			for(local i = 1; i < 7; i++){
				local PObj = obj.getMyPassiveObject(20001+i, obj.getMyPassiveObjectCount(20001+i)-1);
				if(PObj && PObj.getVar("flag").size_vector() == 0)
				{
					local attackInfo = sq_GetCurrentAttackInfo(PObj);
					if(PObj.isMyControlObject())
					{
					attackInfo.setElement(3);
					PObj.getVar("flag").clear_vector();
					PObj.getVar("flag").push_vector(1);
					local ligth_ani_path="passiveobject/unclebang_shared_passive_object/swordman/animation/icewave/icewaveadd"+i.tostring()+".ani";
					local Ani = sq_AddDrawOnlyAniFromParent(PObj, ligth_ani_path, 0, 0, 0);
					sq_moveWithParent(PObj, Ani);
					}
				}
			}
	}
}


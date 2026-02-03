dofile("Video/Thief/damagetool.f");
dofile("Video/Thief/damagenum_enemy.f");
dofile("Video/Thief/damagenum_chr.f");
dofile("Video/Thief/NewRankSystem.f");


function Rest_DamageTestTooL_Time(obj)
{
	if(!obj) return;
	
	
	local on_fiag = obj.getVar("ui_on/off").getInt(0);
	
	if(on_fiag == 2)
	{
		local sq_var = obj.getVar();
		local rest_time = sq_var.GetAnimationMap("rest_time", "common/damage/testtool/icon_07.ani");
		local base_x = 236;
		local base_y = 185;
		sq_AnimationProc(rest_time);
		sq_drawCurrentFrame(rest_time, base_x, base_y, false);
		
		local on = ClickOnTheEffective_IsLBUp(obj,base_x,base_y,27,27);
		if(on)
		{
			local t = obj.getVar("Cut_Time").get_ct_vector(0);
			local currentT = t.Get();
			if(currentT >= 250)
			{

				obj.getVar("ui_on/off").setInt( 0, 1);
				obj.getVar("calculate").setInt( 0, 0);
				
	
				Chr_AbilityUp_InfoRemove(obj)
				local objectManager = obj.getObjectManager();
				for (local i = 0; i < objectManager.getCollisionObjectNumber(); i+=1)
				{
					local object = objectManager.getCollisionObject(i);
					local objatt = sq_GetCNRDObjectToCharacter(obj);
					if (object && obj.isEnemy(object) && object.isObjectType(OBJECTTYPE_ACTIVE) )
						{
								local activeObj = sq_GetCNRDObjectToActiveObject(object);
								activeObj.setValid(false);
						}
				}
					obj.getVar("Cut_Time").clear_ct_vector();

			}
		}

	}

}
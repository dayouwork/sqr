
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_holdandgo")
}

function proc_appendage_holdandgo(appendage) 
{
	if(!appendage) 
	{
		return;
	}
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
	}
	local obj = sq_GetCNRDObjectToSQRCharacter(appendage.getParent());
	local state = obj.sq_GetState();
	local SkillIndex = obj.getCurrentSkillIndex();
	local skill = sq_GetSkill(obj, HOLDANDGO);
	local objectManager = obj.getObjectManager();
	local objectcount = objectManager.getCollisionObjectNumber();
	for(local i=0;i<objectcount;i++)
	{
		local object = objectManager.getCollisionObject(i);
		local array = [60002, 60003, 60013, 60014, 60015, 60016, 60017, 60019, 60060, 600117, 600118, 600119, 600120, 600121];
		for(local m=0;m<array.len();++m)
		{
			local MonsterID = array[m];
			if(object && obj.isEnemy(object) && object.isObjectType(OBJECTTYPE_MONSTER) || object.getCollisionObjectIndex() != MonsterID)continue;
			else if(skill.isSealActiveFunction() == false && !CNSquirrelAppendage.sq_IsAppendAppendage(object, "character/gunner/holdandgo/ap_holdandgo_robot.nut") && object.getVar("yinbao").getBool(0) == false)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(object, obj, HOLDANDGO, false, "character/gunner/holdandgo/ap_holdandgo_robot.nut", false);
				CNSquirrelAppendage.sq_AppendAppendageID(appendage, object, obj, HOLDANDGO, true);
			}
			/*if(object.getZPos() <= 0 && (object.getCollisionObjectIndex() == 60013 || object.getCollisionObjectIndex() == 60014 || object.getCollisionObjectIndex() == 60015
			|| object.getCollisionObjectIndex() == 60016 || object.getCollisionObjectIndex() == 60017))
			{
				object.setMapFollowParent(obj);
				object.setMapFollowType(2);
			}*/
		}
	}
}
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_multiheadshot")
}

function onAttackParent_appendage_multiheadshot(appendage, realAttacker, damager, boundingBox, isStuck)
{
	if(!appendage || isStuck || !damager || !damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
	local Object = sq_GetCNRDObjectToActiveObject(damager); 
	if(Object.isDead()||Object.getHp()<=0)return; 

	local obj = sq_GetCNRDObjectToSQRCharacter(appendage.getParent()); 
	local state = obj.getState();
	if(realAttacker.isObjectType(OBJECTTYPE_PASSIVE)) 
	{
		local passobj = realAttacker.getCollisionObjectIndex();
		switch(passobj)
		{
			case 22001:
				local Width = sq_GetWidthObject(damager) / 2 / 2; 
				local ZPos = sq_GetCenterZPos(boundingBox); 
				local ani = sq_CreateAnimation("", "character/gunner/effect/animation/headshotmonsterup.ani"); 
				local pool = sq_CreatePooledObject(ani, true); 
				sq_SetCurrentDirection(pool, obj.getDirection()); 
				pool.setCurrentPos(sq_GetDistancePos(damager.getXPos(), obj.getDirection(), Width), damager.getYPos()+2, damager.getZPos() + ZPos); 
				pool = sq_SetEnumDrawLayer(pool, ENUM_DRAWLAYER_NORMAL); 
				sq_AddObject(obj, pool, OBJECTTYPE_DRAWONLY, false); 
				
				local ani1 = sq_CreateAnimation("", "character/gunner/effect/animation/headshotmonsterdown.ani"); 
				local pool1 = sq_CreatePooledObject(ani1, true); 
				sq_SetCurrentDirection(pool1, obj.getDirection()); 
				pool1.setCurrentPos(sq_GetDistancePos(damager.getXPos(), obj.getDirection(), Width), damager.getYPos()+2, damager.getZPos() + ZPos); 
				pool1 = sq_SetEnumDrawLayer(pool1, ENUM_DRAWLAYER_NORMAL); 
				sq_AddObject(obj, pool1, OBJECTTYPE_DRAWONLY, false); 
			break;
		}
	}
}




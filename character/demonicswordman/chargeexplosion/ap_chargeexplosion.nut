
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_chargeexplosion")
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_chargeexplosion")
}

function proc_appendage_chargeexplosion(appendage)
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
		return;
	}
	local substate = sourceObj.getVar("ChargeExplosionsubstate").get_vector(0);
	if(substate < 2)
	{
		local posX = sq_GetDistancePos(sourceObj.getXPos(), sourceObj.getDirection(), -50);
		sq_SetCurrentPos(parentObj, posX, sourceObj.getYPos() - 1, 0);
	}
}

function onStart_appendage_chargeexplosion(appendage)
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
		return;
	}	
}

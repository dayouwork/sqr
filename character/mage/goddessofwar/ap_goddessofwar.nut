
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_goddessofwar")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_goddessofwar")
	appendage.sq_AddFunctionName("isEnd", "isEnd_appendage_goddessofwar")
}


function sq_AddEffect(appendage)
{
	if(!appendage)
		return;

}



function onStart_appendage_goddessofwar(appendage)
{
	if(!appendage) 
	{
		return;
	}


	local obj = appendage.getParent();		


}


function onEnd_appendage_goddessofwar(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	if(!parentObj) 
	{
		appendage.setValid(false);
		return;
	}


}


function isEnd_appendage_goddessofwar(appendage)
{
	if(!appendage)
		return false;
	local parentObj = appendage.getParent();
	if(!parentObj) 
	{
		appendage.setValid(false);
		return;
	}

	return false;
}
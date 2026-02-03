
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_snakechaos")
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_snakechaos")
}

function sq_AddEffect(appendage)
{
	if(!appendage)
		return;

}

function proc_appendage_snakechaos(appendage)
{
	if(!appendage) {
		return;
	}

}



function onStart_appendage_snakechaos(appendage)
{
	if(!appendage) {
		return;
	}
	
	local obj = appendage.getParent();	
}


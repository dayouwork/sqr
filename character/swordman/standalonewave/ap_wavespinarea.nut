








function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_TalismanOfOppression")
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_TalismanOfOppression")//創建時觸發一次

}




function proc_appendage_TalismanOfOppression(appendage)
{
	if(!appendage)	return;
	local obj = appendage.getParent();
	local Source = appendage.getSource();
	if(!Source)	return;
	local objVar = Source.getVar("WaveSpinArea").getInt(0);//得到
	if(objVar == 1)
	{
		appendage.setValid(false);
		return;
	}


}

function onStart_appendage_TalismanOfOppression(appendage)
{
	if(!appendage) return;

}

























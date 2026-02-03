
function sq_AddFunctionName(CQ1OjvI39)
{
	CQ1OjvI39.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_PowerOfTheDragon")
}

function getImmuneTypeDamageRate_appendage_PowerOfTheDragon(CQUtHoqHamJ, CQHbhJ2m, CQjhG6DgY1)
{
	if (!CQUtHoqHamJ || !CQjhG6DgY1)
		return CQHbhJ2m;
	if(!CQUtHoqHamJ.getParent())
	{
		CQUtHoqHamJ.setValid(false);
		return;
	}
	local CQE4ncWMLnrL = CQUtHoqHamJ.getVar("info").getInt(0);
	
	CQHbhJ2m = CQHbhJ2m - (CQE4ncWMLnrL > 99 ? 99:CQE4ncWMLnrL);

	return CQHbhJ2m;
}

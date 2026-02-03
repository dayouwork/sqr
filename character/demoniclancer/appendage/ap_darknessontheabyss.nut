
function sq_AddFunctionName(CQKhWLj8)
{
	CQKhWLj8.sq_AddFunctionName("drawAppend", "drawAppend_appendage_DarknessOnTheAbyss")
	CQKhWLj8.sq_AddFunctionName("proc", "proc_appendage_DarknessOnTheAbyss")
	CQKhWLj8.sq_AddFunctionName("onStart", "onStart_appendage_DarknessOnTheAbyss")
	CQKhWLj8.sq_AddFunctionName("onEnd", "onEnd_appendage_DarknessOnTheAbyss")
	CQKhWLj8.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DarknessOnTheAbyss")
}

function onVaildTimeEnd_appendage_DarknessOnTheAbyss(CQT4871ZNN)
{
	if(!CQT4871ZNN) return;

	local CQsZWYS = CQT4871ZNN.getParent();
	local CQ6A7urla = CQT4871ZNN.getSource();

	if(!CQ6A7urla || !CQsZWYS) {
		CQT4871ZNN.setValid(false);
		return;
	}

}

function proc_appendage_DarknessOnTheAbyss(CQeuIH64RVr)
{
	if(!CQeuIH64RVr)	return;
	local CQXUl5Ja = CQeuIH64RVr.getParent();
	if(!CQXUl5Ja)
	{
		CQeuIH64RVr.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DarknessOnTheAbyss(CQxkLziqKI)
{
	if(!CQxkLziqKI)	return;
	local CQP6qtY = CQxkLziqKI.getParent();
	appendage_onStart_DarknessOnTheAbyss(CQxkLziqKI);
	return;
}

function onEnd_appendage_DarknessOnTheAbyss(CQ9C3F7HP)
{
	if(!CQ9C3F7HP)	return;
	
	local CQtSp2Kokax = CQ9C3F7HP.getParent();
	CQtSp2Kokax = sq_GetCNRDObjectToActiveObject(CQtSp2Kokax);
	if(!CQtSp2Kokax) return;
	
	if(!CQtSp2Kokax.isMovablePos(CQtSp2Kokax.getXPos(), CQtSp2Kokax.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQtSp2Kokax,200);
	return;
}

function drawAppend_appendage_DarknessOnTheAbyss(CQBi3Tmb, CQvmprgMVm, CQDTgAB, CQR7FMOyG, CQUVbhQddb8)
{
	if(!CQBi3Tmb) return;
	local CQHDNQhVsD = CQBi3Tmb.getParent();
	if(!CQHDNQhVsD)
	{
		CQBi3Tmb.setValid(false);
		return;
	}
	
	return;
}

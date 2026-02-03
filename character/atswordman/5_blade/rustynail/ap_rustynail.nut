
function sq_AddFunctionName(CQ3hQVtBua5c)
{
	CQ3hQVtBua5c.sq_AddFunctionName("proc", "proc_appendage_RustyNail")
	CQ3hQVtBua5c.sq_AddFunctionName("onStart", "onStart_appendage_RustyNail")
	CQ3hQVtBua5c.sq_AddFunctionName("onEnd", "onEnd_appendage_RustyNail")
	CQ3hQVtBua5c.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_RustyNail")
	CQ3hQVtBua5c.sq_AddFunctionName("drawAppend", "drawAppend_appendage_RustyNail")
}


function onVaildTimeEnd_appendage_RustyNail(CQq53fxtC4pgKK)
{
	if(!CQq53fxtC4pgKK) return;

	local CQKXpU5cqmg = CQq53fxtC4pgKK.getParent();
	local CQkAhHH8FGSX = CQq53fxtC4pgKK.getSource();

	if(!CQkAhHH8FGSX || !CQKXpU5cqmg) {
		CQq53fxtC4pgKK.setValid(false);
		return;
	}

}

function proc_appendage_RustyNail(CQwup5uOx1x)
{
	if(!CQwup5uOx1x)	return;
	local CQZUhxceanLpZ = CQwup5uOx1x.getParent();
	local CQzkFt6l1D = CQwup5uOx1x.getSource();
	CQzkFt6l1D = sq_GetCNRDObjectToSQRCharacter(CQzkFt6l1D);
	if(!CQzkFt6l1D || !CQZUhxceanLpZ) {
		CQwup5uOx1x.setValid(false);
		return;
	}
	if(CQzkFt6l1D.getState() != STATE_RUSTYNAIL)
		CQwup5uOx1x.setValid(false);
	return;
}

function onStart_appendage_RustyNail(CQO6bFaZWd1Y)
{
	if(!CQO6bFaZWd1Y)	return;
	local CQ8CN3UaLYygH4 = CQO6bFaZWd1Y.getParent();
	
	CQO6bFaZWd1Y.getVar("line").clear_ani_vector();
	local CQWSyTfqhA8 = CQ8CN3UaLYygH4.getVar().GetAnimationMap("line", "character/swordman/effect/animation/atrustynail/wire/wire.ani");
	CQO6bFaZWd1Y.getVar("line").push_ani_vector(CQWSyTfqhA8);
	
	return;
}

function onEnd_appendage_RustyNail(CQVD9rC4A8sCa)
{
	if(!CQVD9rC4A8sCa)	return;
	
	local CQYoPSIH5x = CQVD9rC4A8sCa.getParent();
	CQYoPSIH5x = sq_GetCNRDObjectToActiveObject(CQYoPSIH5x);
	if(!CQYoPSIH5x) return;
	
	if(!CQYoPSIH5x.isMovablePos(CQYoPSIH5x.getXPos(), CQYoPSIH5x.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQYoPSIH5x,200);
	return;
}

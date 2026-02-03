
function sq_AddFunctionName(CQthqpawYfRF)
{
	CQthqpawYfRF.sq_AddFunctionName("proc", "proc_appendage_FistOfExplosion")
	CQthqpawYfRF.sq_AddFunctionName("onStart", "onStart_appendage_FistOfExplosion")
	CQthqpawYfRF.sq_AddFunctionName("onEnd", "onEnd_appendage_FistOfExplosion")
	CQthqpawYfRF.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_FistOfExplosion")
}

function onVaildTimeEnd_appendage_FistOfExplosion(CQBjKLU6LyAEPb)
{
	if(!CQBjKLU6LyAEPb) return;

	local CQv5q7fKhSx = CQBjKLU6LyAEPb.getParent();
	local CQDX3YAEA9LvA = CQBjKLU6LyAEPb.getSource();
	
	if(!CQDX3YAEA9LvA || !CQv5q7fKhSx) {
		CQBjKLU6LyAEPb.setValid(false);
		return;
	}

}

function onEnd_appendage_FistOfExplosion(CQRApiek5r)
{
	if(!CQRApiek5r)	return;
	destroyObjectByVar(CQRApiek5r, "effect");
	local CQiigHT2UPM6 = CQRApiek5r.getParent();
	CQiigHT2UPM6 = sq_GetCNRDObjectToActiveObject(CQiigHT2UPM6);
	if(!CQiigHT2UPM6) return;
	
	if(!CQiigHT2UPM6.isMovablePos(CQiigHT2UPM6.getXPos(), CQiigHT2UPM6.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQiigHT2UPM6,200);
	return;
}

function proc_appendage_FistOfExplosion(CQ1mF52GV7yVsv)
{
	if(!CQ1mF52GV7yVsv)	return;
	local CQnTbzDUlw = CQ1mF52GV7yVsv.getParent();
	local CQG7NtWRpKsa = CQ1mF52GV7yVsv.getSource();
	CQG7NtWRpKsa = sq_GetCNRDObjectToCollisionObject(CQG7NtWRpKsa);
	if(!CQG7NtWRpKsa || !CQnTbzDUlw) {
		CQ1mF52GV7yVsv.setValid(false);
		return;
	}
	
	local CQhVbF7Nd5jro7 = CQ1mF52GV7yVsv.getTimer().Get();
	local CQpDB2KueqF = CQ1mF52GV7yVsv.getVar("info").get_vector(0);
	local CQ3otTov2HvUp = CQ1mF52GV7yVsv.getVar("info").get_vector(1);
	
	if(CQhVbF7Nd5jro7 > CQpDB2KueqF)
	{
		if(!CQ1mF52GV7yVsv.getVar().getBool(0))
		{
			CQ1mF52GV7yVsv.getVar().setBool(0, true);
			if(CQG7NtWRpKsa.getState() != 11 && CQG7NtWRpKsa.isMyControlObject())
				CQG7NtWRpKsa.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
			
			destroyObjectByVar(CQ1mF52GV7yVsv, "effect");
			
			if(CQnTbzDUlw.isInDamagableState(CQG7NtWRpKsa))
			{
				sq_SendHitObjectPacket(CQG7NtWRpKsa, CQnTbzDUlw, 0, 0, CQnTbzDUlw.getCurrentAnimation() ? sq_GetObjectHeight(CQnTbzDUlw)/2:20);
				changQingATSwordmanMyAnimationS(sq_AddDrawOnlyAniFromParent(CQnTbzDUlw, "character/swordman/effect/animation/atfistofexplosion/hit03explosion.ani", 0, 0, CQnTbzDUlw.getCurrentAnimation() ? sq_GetObjectHeight(CQnTbzDUlw)/2:20), CQ1mF52GV7yVsv.getVar("info").get_vector(3)*0.01);
				if(CQG7NtWRpKsa.isMyControlObject())
					sq_SetMyShake(CQG7NtWRpKsa, 5, 300);
			}
		}
		else
		{
			if(IsIntervalATSwordman(CQ1mF52GV7yVsv, CQ1mF52GV7yVsv.getVar("info").get_vector(2), "interval"))
			{
				if(CQnTbzDUlw.isInDamagableState(CQG7NtWRpKsa))
				{
					sq_SendHitObjectPacket(CQG7NtWRpKsa, CQnTbzDUlw, 0, 0, CQnTbzDUlw.getCurrentAnimation() ? sq_GetObjectHeight(CQnTbzDUlw)/2:20);
					CQ1mF52GV7yVsv.getVar("info").set_vector(1, CQ3otTov2HvUp - 1);
				}
			}
		}
	}
	if(CQ3otTov2HvUp <= 1)
		CQ1mF52GV7yVsv.setValid(false);
	return;
}

function onStart_appendage_FistOfExplosion(CQqq9rvBvg)
{
	if(!CQqq9rvBvg)	return;
	local CQKlPA8AOUw8 = CQqq9rvBvg.getParent();
	
	destroyObjectByVar(CQqq9rvBvg, "effect");
	local CQT8zMLWjF3MyX = sq_AddDrawOnlyAniFromParent(CQKlPA8AOUw8, "character/swordman/effect/animation/atfistofexplosion/hit02loop.ani", 0, 0, CQKlPA8AOUw8.getCurrentAnimation() ? sq_GetObjectHeight(CQKlPA8AOUw8)/2:20);
	sq_moveWithParent(CQKlPA8AOUw8, CQT8zMLWjF3MyX);
	CQqq9rvBvg.getVar("effect").push_obj_vector(CQT8zMLWjF3MyX);
		
	return;
}

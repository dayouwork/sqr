
function preloadSkill_AllGrowJob(obj)
{
	if(!obj) return;
	local info = SKILL_CUTSCENE_ANI_CONFIG_INFO.rawget(sq_getJob(obj));
	if(!info) return;
	
	foreach(skillIndex,aniList in info)
	{
		local skillLevel = sq_GetSkillLevel(obj, skillIndex);
		if(skillLevel && skillLevel > 0)
		{
			foreach(aniFilename in aniList)
				preloadByAniName(obj,aniFilename);
		}
	}
}

function preloadByAniName(obj, aniFilename)
{	
	local ani;
	try {
		ani = sq_CreateAnimation("",aniFilename);	
	} catch(exceptiond) {
		return;
	}
	preloadByAni(obj,ani);	
}

function preloadByAni(obj, ani)
{
	if(!ani) return;
	local pooledObj;
	try {
		ani.setRGBA(0,0,0,0);
		pooledObj = sq_CreatePooledObject(ani,true);
		pooledObj.setCurrentPos(-99998,-99998,-99998);
		sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);
	} catch(exceptionb) {
		return;
	}
	
	for(local i = 0; i < 999; i++)
	{
		try {
			sq_SetAnimationFrameIndex(ani,i);
		} catch(exceptionc) {
			return;
		}
		if(sq_GetAnimationFrameIndex(ani) != i)
		{
			pooledObj.setValid(false);
			return;
		}
	}
	
}
//?��??�置?�量
SETTING <- {
	//??��伤�??�制
	DUNGEONTABLE = {
		//洛兰 伤�? 10%
		[25617] = 1,
		//洛兰深处 伤�? 100%
		[25618] = 1
	}
}

//?�辑代码
function setDungeonDamageRate(obj) {
	if (!obj) return;
	local dungeonRate = 1.0;
	
	local stage = sq_GetGlobaludpModuleStage();
	if (!stage) return hp;
	local dungeon = sq_GetDungeonByStage(stage);
	local dungeonIndex = sq_GetDuegonIndex(dungeon);
	
	if (dungeonIndex in SETTING.DUNGEONTABLE) {
		dungeonRate = SETTING.DUNGEONTABLE[dungeonIndex].tofloat() / 100;
	}
	return dungeonRate.tofloat();
}
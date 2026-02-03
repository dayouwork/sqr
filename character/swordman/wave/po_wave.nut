

//?�定義狀??
STATE_STAY   <- 2;
STATE_DAMAGE <- 3;
STATE_END	 <- 4;

//?�效被傳?�據?�觸?�，obj:?�效對象，receiveData:被傳?�的?�據

function setCustomData_po_swordman798181423(obj, receiveData)
{
	if(!obj)
	return;
	local skilltype = receiveData.readDword();
	obj.getVar("skill").clear_vector();//每次使用?�先清除
	obj.getVar("skill").push_vector(skilltype);
	switch(skilltype)//?�斷?�?�主要作?�就??��並特??
	{
		case 62:
					local attackBonusRate = receiveData.readDword();
					local Time = receiveData.readDword();
					local attackInfo = sq_GetCustomAttackInfo(obj, 0);//得到etc ?�第0?�攻?�信??
					sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);//�?��?�擊信息?�攻?�百?�比??
					sq_SetCurrentAttackInfo(obj, attackInfo);//�?��?�前?�效?�攻?�信??
					obj.sendStateOnlyPacket(STATE_STAY);//設置?�態為STATE_STAY，觸?�setState?�數
					sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_NORMAL);//?�變?�層
					
					//傳遞�??�數??
					obj.getVar().clear_vector();//清除
					local objVar = obj.getVar();//得到
					objVar.push_vector(Time);//?�間
					
					

		break;


		case 99:
					local attackBonusRate = receiveData.readDword();
					local attackBonusRateEx = receiveData.readDword();
					local Time = receiveData.readDword();
					local Interval = receiveData.readDword();
					//異常?�據
					local ExProbaBility = receiveData.readDword();
					local ExLeve = receiveData.readDword();
					local ExTime = receiveData.readDword();
					local ExattackBonusRate = receiveData.readDword();
					local attackInfo = sq_GetCustomAttackInfo(obj, 1);//得到etc ?�第0?�攻?�信??
					sq_SetCurrentAttackPower(attackInfo, attackBonusRate);//�?��?�擊信息?�攻?�百?�比??
					
					//�?��?�擊?�常?�?�；?�擊信息，，異常類型，概?�，等級，時?�，傷�?
					sq_SetChangeStatusIntoAttackInfo(attackInfo, 0, ACTIVESTATUS_BURN, ExProbaBility, ExLeve, ExTime,ExattackBonusRate);
					sq_SetCurrentAttackInfo(obj, attackInfo);//�?��?�前?�效?�攻?�信??
					sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_BOTTOM);//?�變?�層
					obj.sendStateOnlyPacket(STATE_STAY);//設置?�態為STATE_STAY，觸?�setState?�數
					
					//傳遞�??�數??
					obj.getVar().clear_vector();//清除
					local objVar = obj.getVar();//得到
					objVar.push_vector(attackBonusRateEx);//?�炸?�擊??
					objVar.push_vector(Time);//?�間
					objVar.push_vector(Interval);//?�隔
		break;

		case 74:
					local attackBonusRate = receiveData.readDword();
					local attackBonusRateEx = receiveData.readDword();
					local Time = receiveData.readDword();
					local attackInfo = sq_GetCustomAttackInfo(obj, 2);//得到etc ?�第0?�攻?�信??
					sq_SetCurrentAttackPower(attackInfo, attackBonusRate);//�?��?�擊信息?�攻?�百?�比??
					sq_SetCurrentAttackInfo(obj, attackInfo);//�?��?�前?�效?�攻?�信??
					obj.sendStateOnlyPacket(STATE_STAY);//設置?�態為STATE_STAY，觸?�setState?�數

					//傳遞�??�數??
					obj.getVar().clear_vector();//清除
					local objVar = obj.getVar();//得到
					objVar.push_vector(attackBonusRateEx);//?�炸?�擊??
					objVar.push_vector(Time);//?�續?�間
					obj.getVar("WaveSpinArea").setInt(0, 0);
					
					sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_BOTTOM);//?�變?�層
		break;
		
	}
}



function setState_po_swordman798181423(obj, state, datas)
{
	if(!obj) return;
	
	obj.getVar("state").clear_vector(); // state vector
	obj.getVar("state").push_vector(state);
	local skilltype = obj.getVar("skill").get_vector(0);
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	switch(skilltype)//?�斷?�?�主要作?�就??��並特??
	{
		case 62:

					if(state == STATE_STAY)
					{
						local ani = sq_CreateAnimation("","passiveobject/swordman_798181423/animation/standalonewave/standalonewavenewfrontstart_00.ani");//?�始
						obj.setCurrentAnimation(ani);
						local size = parentChr.sq_GetIntData(62, 17);
						local sizeRate = size.tofloat() / 100.0;
						local currentAni = sq_GetCurrentAnimation(obj);
						currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
						currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
						sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
						als_ani(obj, "passiveobject/swordman_798181423/animation/standalonewave/standalonewavenewbottomstart_00.ani", 0, -30, 0, 0, size, 0, 0, 1.0);
						obj.sq_PlaySound("STANDALONEWAVE_E_LOOP");
						
					}
					else if(state == STATE_END)
					{
						RemoveAllAni(obj)
						local ani = sq_CreateAnimation("","passiveobject/swordman_798181423/animation/standalonewave/standalonewavelightningnewfrontend_00.ani");//?�?�爆??
						obj.setCurrentAnimation(ani);
						local size = parentChr.sq_GetIntData(62, 17);
						local sizeRate = size.tofloat() / 100.0;
						local currentAni = sq_GetCurrentAnimation(obj);
						currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
						currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
						sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
						als_ani(obj, "passiveobject/swordman_798181423/animation/standalonewave/standalonewavenewbottomend_00.ani", 0, -30, 0, 0, size, 0, 0, 1.0);
						obj.sq_PlaySound("STANDALONEWAVE_E_EXP");
						sq_SetMyShake(obj, 8, 200);
					}
		break;
		case 99:
					if(state == STATE_STAY)
					{
						local ani = sq_CreateAnimation("","passiveobject/swordman_798181423/animation/firewaveex/firewaveltcrackstart_back00.ani");//?�地??
						obj.setCurrentAnimation(ani);
						local size = parentChr.sq_GetIntData(99, 5);
						local sizeRate = size.tofloat() / 100.0;
						local currentAni = sq_GetCurrentAnimation(obj);
						currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
						currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
						sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
						local sizemove = parentChr.sq_GetIntData(99, 5);
						als_ani(obj, "passiveobject/swordman_798181423/animation/firewaveex/firewaveltcrackstart_front08.ani", 0+sizemove/9, 0, 0, 0, size, 0, 0, 1.0);
						sq_SetMyShake(obj, 8, 200);
						obj.setTimeEvent(0, Interval, 999, true);	//�?.5秒攻?��?次，?�共10�?
					}
					
					else if(state == STATE_DAMAGE)
					{
						local ani = sq_CreateAnimation("","passiveobject/swordman_798181423/animation/firewaveex/firewaveltcrackloop_00.ani");//循環?�擊ani
						obj.setCurrentAnimation(ani);
						sq_SetMyShake(obj, 8, 200);
						local size = parentChr.sq_GetIntData(99, 5);
						local sizeRate = size.tofloat() / 100.0;
						local currentAni = sq_GetCurrentAnimation(obj);
						currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
						currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
						sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
						local objVar = obj.getVar();//得到
						local Time = objVar.get_vector(1);//?�間
						local Interval = objVar.get_vector(2);//?�隔
						obj.setTimeEvent(0, Interval, 999, true);	//�?.5秒攻?��?次，?�共10�?
					}

					else if(state == STATE_END)
					{
						local objVar = obj.getVar();//得到
						local attackBonusRate = objVar.get_vector(0);//?�炸?�擊??
						local attackInfo = sq_GetCustomAttackInfo(obj, 1);//得到etc ?�第0?�攻?�信??
						sq_SetCurrentAttackPower(attackInfo, attackBonusRate);//�?��?�擊信息?�攻?�百?�比??
						sq_SetCurrentAttackInfo(obj, attackInfo);//�?��?�前?�效?�攻?�信??
						local ani = sq_CreateAnimation("","passiveobject/swordman_798181423/animation/firewaveex/firewaveltcrackend_back04.ani");//?�擊
						obj.setCurrentAnimation(ani);
						obj.resetHitObjectList();//?�置?�擊
						sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_NORMAL);//?�變?�層
						local size = parentChr.sq_GetIntData(99, 5);
						local sizeRate = size.tofloat() / 100.0;
						local currentAni = sq_GetCurrentAnimation(obj);
						currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
						currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
						sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
						als_ani(obj, "passiveobject/swordman_798181423/animation/firewaveex/firewaveltcrackend_back00.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
						sq_SetMyShake(obj, 8, 200);
					}
		break;

		case 74:

					if(state == STATE_STAY)
					{
						local ani = sq_CreateAnimation("","passiveobject/swordman_798181423/animation/wavespinarea/attackbox.ani");//?�擊�?
						obj.setCurrentAnimation(ani);

						obj.setTimeEvent(0, 200, 999, true);	//�?.5秒攻?��?次，?�共10�?
						local pooledObj1 = CreateAniRate(obj,"passiveobject/swordman_798181423/animation/wavespinarea/lightninggod/wavespinareablueballnormal_00.ani",ENUM_DRAWLAYER_NORMAL,obj.getXPos(),obj.getYPos(),obj.getZPos(),0.8,1.0)
						local pooledObj2 = CreateAniRate(obj,"passiveobject/swordman_798181423/animation/wavespinarea/lightninggod/wavespinareablueballnormal_00.ani",ENUM_DRAWLAYER_NORMAL,obj.getXPos(),obj.getYPos(),obj.getZPos(),0.8,1.0)
						local pooledObj3 = CreateAniRate(obj,"passiveobject/swordman_798181423/animation/wavespinarea/lightninggod/wavespinareablueballnormal_00.ani",ENUM_DRAWLAYER_NORMAL,obj.getXPos(),obj.getYPos(),obj.getZPos(),0.8,1.0)
						
						local pooledObj6 = createPooledObjEff(obj, "passiveobject/swordman_798181423/animation/wavespinarea/lightninggod/wavespinareabluebottoma_00.ani",obj.getXPos(),obj.getYPos(),obj.getZPos() ,ENUM_DRAWLAYER_BOTTOM,obj.getDirection());//循環魔法??
						local pooledObj5 = createPooledObjEff(obj, "passiveobject/swordman_798181423/animation/wavespinarea/lightninggod/wavespinareabluebottomb_00.ani",obj.getXPos(),obj.getYPos(),obj.getZPos() ,ENUM_DRAWLAYER_BOTTOM,obj.getDirection());//循環魔法??
						
						local pooledObj7 = createPooledObjEff(obj, "passiveobject/swordman_798181423/animation/wavespinarea/lightninggod/wavespinareablueballdodge_00.ani",obj.getXPos(),obj.getYPos(),obj.getZPos()+100 ,ENUM_DRAWLAYER_NORMAL,obj.getDirection());//�?��?�球
						local pooledObj8 = createPooledObjEff(obj, "passiveobject/swordman_798181423/animation/wavespinarea/lightninggod/wavespinareablueballtranceline_00.ani",obj.getXPos(),obj.getYPos(),obj.getZPos()+80 ,ENUM_DRAWLAYER_NORMAL,obj.getDirection());
						obj.getVar("aniobj").clear_obj_vector();//清除
						obj.getVar("aniobj").push_obj_vector(pooledObj1);//?�入
						obj.getVar("aniobj").push_obj_vector(pooledObj2);//?�入
						obj.getVar("aniobj").push_obj_vector(pooledObj3);//?�入
						obj.getVar("aniobj").push_obj_vector(pooledObj5);//?�入
						obj.getVar("aniobj").push_obj_vector(pooledObj6);//?�入
						obj.getVar("aniobj").push_obj_vector(pooledObj7);//?�入
						obj.getVar("aniobj").push_obj_vector(pooledObj8);//?�入
						local size = 150
						local sizeRate = size.tofloat() / 100.0;
						local currentAni = sq_GetCurrentAnimation(obj);
						sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
					}

					
					else if(state == STATE_DAMAGE)
					{
						local objVar = obj.getVar();//得到
						local attackBonusRate = objVar.get_vector(0);//?�炸?�擊??
						local attackInfo = sq_GetCustomAttackInfo(obj, 2);//得到etc ?�第0?�攻?�信??
						sq_SetCurrentAttackPower(attackInfo, attackBonusRate);//�?��?�擊信息?�攻?�百?�比??
						sq_SetCurrentAttackInfo(obj, attackInfo);//�?��?�前?�效?�攻?�信??
						local ani = sq_CreateAnimation("","passiveobject/swordman_798181423/animation/wavespinarea/attackboxexp.ani");//?�擊�?
						obj.setCurrentAnimation(ani);
						sq_SetMyShake(obj, 8, 200);
						obj.sq_PlaySound("WAVESPINAREA_E_EXP");
						local size = 150
						local sizeRate = size.tofloat() / 100.0;
						local currentAni = sq_GetCurrentAnimation(obj);
						sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
						local pooledObj1 = obj.getVar("aniobj").get_obj_vector(0);//得到�?�?
						local pooledObj2 = obj.getVar("aniobj").get_obj_vector(1);//得到�?�?
						local pooledObj3 = obj.getVar("aniobj").get_obj_vector(2);//得到�?�?
						createPooledObjEff(obj, "passiveobject/swordman_798181423/animation/wavespinarea/lightninggod/wavespinareablueballboomadodge_00.ani",sq_GetXPos(pooledObj1),sq_GetYPos(pooledObj1),sq_GetZPos(pooledObj1) ,ENUM_DRAWLAYER_NORMAL,obj.getDirection());
						createPooledObjEff(obj, "passiveobject/swordman_798181423/animation/wavespinarea/lightninggod/wavespinareablueballboomadodge_00.ani",sq_GetXPos(pooledObj2),sq_GetYPos(pooledObj2),sq_GetZPos(pooledObj2) ,ENUM_DRAWLAYER_NORMAL,obj.getDirection());
						createPooledObjEff(obj, "passiveobject/swordman_798181423/animation/wavespinarea/lightninggod/wavespinareablueballboomadodge_00.ani",sq_GetXPos(pooledObj3),sq_GetYPos(pooledObj3),sq_GetZPos(pooledObj3) ,ENUM_DRAWLAYER_NORMAL,obj.getDirection());
						RemoveAllAni(obj);
					}


	}
}


//?�效存在?�間一?�觸?�，obj:?�效對象
function procAppend_po_swordman798181423(obj)
{
	if(!obj) return;
	local skilltype = obj.getVar("skill").get_vector(0);
	local state = obj.getState();//對象�?得到?��?
	switch(skilltype)//?�斷?�?�主要作?�就??��並特??
	{
		case 62:
					//?�怪；對象，檢?�距??��?�向，自身於對象?�限?�距???�制高度,?�制y?�圍??每次移動多少?�素
					setRangeObjectXPos(obj, 175, ENUM_DIRECTION_NEUTRAL, 30, 200, 0, 2);
					if(state == STATE_STAY)
					{
						local time = sq_GetObjectTime(obj);//得到對象?�間
						local ani = obj.getCurrentAnimation();//角色；特?�；繪畫對象
						local currentT = sq_GetCurrentTime(ani);//ani得到當前?�間
						local delay = ani.getDelaySum(0, 10);//第幾幀到第幾幀總和
						if(currentT >= delay)
						{
							if(!obj.getVar("limitation221_1").getBool(0))
							{
								obj.getVar("limitation221_1").setBool(0, true);
								local x = obj.getXPos();//x
								local y = obj.getYPos();//y
								local z = obj.getZPos();//z
								local direction = obj.getDirection();//得到?�向 對象�?
								local pooledObj = createPooledObjEff(obj, "passiveobject/swordman_798181423/animation/standalonewave/standalonewavelightningnewfrontloop_00.ani",x,y+20,z+20 ,ENUM_DRAWLAYER_NORMAL,direction);//循環魔法??
								obj.getVar("aniobj").push_obj_vector(pooledObj);//?�入
								
							}
						}
						
						//?�c
						local chr = sq_GetCNRDObjectToSQRCharacter(obj.getTopCharacter());//得到角色
						local isVertical = sq_IsKeyDown(OPTION_HOTKEY_JUMP , ENUM_SUBKEY_TYPE_ALL);
						if(chr && chr.getState() == 250 && isVertical)//?�在?�?��???
						{
							if(chr.isMyControlObject())//角色??��?�制?�對�?
							{
								chr.sq_IntVectClear();//清除
								chr.sq_IntVectPush(2);//?�入
								chr.sq_AddSetStatePacket(250, STATE_PRIORITY_USER, true);//?�送�???
								obj.sendStateOnlyPacket(STATE_END);
	
							}
						}

					}
					else if(state == STATE_DAMAGE)
					{
						local time = sq_GetObjectTime(obj);//得到對象?�間
						local ani = obj.getCurrentAnimation();//角色；特?�；繪畫對象
						local currentT = sq_GetCurrentTime(ani);//ani得到當前?�間
						local objVar = obj.getVar();//得到
						local Time = objVar.get_vector(0);//?�間
						if(currentT >= Time)
						{
							local chr = sq_GetCNRDObjectToSQRCharacter(obj.getTopCharacter());//得到角色
							local isVertical = sq_IsKeyDown(OPTION_HOTKEY_JUMP , ENUM_SUBKEY_TYPE_ALL);
							if(chr && chr.getState() == 250 )//?�在?�?��???
							{
								if(chr.isMyControlObject())//角色??��?�制?�對�?
								{
									chr.sq_IntVectClear();//清除
									chr.sq_IntVectPush(2);//?�入
									chr.sq_AddSetStatePacket(250, STATE_PRIORITY_USER, true);//?�送�???

								}
							}
							obj.sendStateOnlyPacket(STATE_END);
						}
						
						
						//?�c
						local chr = sq_GetCNRDObjectToSQRCharacter(obj.getTopCharacter());//得到角色
						local isVertical = sq_IsKeyDown(OPTION_HOTKEY_JUMP , ENUM_SUBKEY_TYPE_ALL);
						if(chr && chr.getState() == 250 && isVertical)//?�在?�?��???
						{
							if(chr.isMyControlObject())//角色??��?�制?�對�?
							{
								chr.sq_IntVectClear();//清除
								chr.sq_IntVectPush(2);//?�入
								chr.sq_AddSetStatePacket(250, STATE_PRIORITY_USER, true);//?�送�???
								obj.sendStateOnlyPacket(STATE_END);
	
							}
						}
					}

		break;

		case 99:
					if(state == STATE_DAMAGE)
					{
						local time = sq_GetObjectTime(obj);//得到對象?�間
						local ani = obj.getCurrentAnimation();//角色；特?�；繪畫對象
						local currentT = sq_GetCurrentTime(ani);//ani得到當前?�間
						local objVar = obj.getVar();//得到
						local Time = objVar.get_vector(1);//?�間
						if(currentT >= Time)
						{
							obj.sendStateOnlyPacket(STATE_END);	
						}
					}
		break;

		case 74:
				if(state == STATE_STAY)
				{
					

					local pooledObj1 = obj.getVar("aniobj").get_obj_vector(0);//得到�?�?
					local pooledObj2 = obj.getVar("aniobj").get_obj_vector(1);//得到�?�?
					local pooledObj3 = obj.getVar("aniobj").get_obj_vector(2);//得到�?�?
					local ani = obj.getCurrentAnimation();//角色；特?�；繪畫對象
					local currentT = sq_GetCurrentTime(ani);//ani得到當前?�間
					local currentSpeedRate = 0.7;//額外計算???�度??
					local defaultRoundTime = 400;//每隔多少秒轉一??
					local base100Angle = 18000;//?�始角度 這裏應�???���?100 ?�大角�?��360
					local current100Angle = (base100Angle + (36000 * currentSpeedRate * currentT / defaultRoundTime)) % 36000;//?�據當前?�間跟總時??跟初始角�??算出當前角度
					local angle = (current100Angle.tofloat() / 100.0);//?�以100 得到正常角度

					ObjSurround1(obj, 150, angle, pooledObj1, 80 , -0.7);
					
					//local currentT = sq_GetCurrentTime(ani);//ani得到當前?�間
					local currentSpeedRate = 0.5;//額外計算???�度??
					local defaultRoundTime = 400;//每隔多少秒轉一??
					local base100Angle = 18000;//?�始角度 這裏應�???���?100 ?�大角�?��360
					local current100Angle = (base100Angle + (36000 * currentSpeedRate * currentT / defaultRoundTime)) % 36000;//?�據當前?�間跟總時??跟初始角�??算出當前角度
					local angle = (current100Angle.tofloat() / 100.0);//?�以100 得到正常角度
					
					ObjSurround1(obj, 150, angle, pooledObj2, 80 , -0.5);
					
					
					//local currentT = sq_GetCurrentTime(ani);//ani得到當前?�間
					local currentSpeedRate = 0.6;//額外計算???�度??
					local defaultRoundTime = 400;//每隔多少秒轉一??
					local base100Angle = 18000;//?�始角度 這裏應�???���?100 ?�大角�?��360
					local current100Angle = (base100Angle + (36000 * currentSpeedRate * currentT / defaultRoundTime)) % 36000;//?�據當前?�間跟總時??跟初始角�??算出當前角度
					local angle = (current100Angle.tofloat() / 100.0);//?�以100 得到正常角度
					ObjSurround1(obj, 150, angle, pooledObj3, 80 , 0.3);



	
					local objVar = obj.getVar();//得到
					local Time = objVar.get_vector(1);//?�間
					if(currentT >= Time)
					{

							local chr = sq_GetCNRDObjectToSQRCharacter(obj.getTopCharacter());//得到角色
							if(chr && chr.getState() == 252 )//?�在?�?��???
							{
								

									chr.sq_IntVectClear();//清除
									chr.sq_IntVectPush(2);//?�入
									chr.sq_AddSetStatePacket(252, STATE_PRIORITY_USER, true);//?�送�???
									

							}
							obj.getVar("WaveSpinArea").setInt(0, 1);
							obj.stopTimeEvent(0);
							obj.sendStateOnlyPacket(STATE_DAMAGE);

					}
				}


		break;

	}
}

function ObjSurround1(target, radius, angle, obj, offset ,angle1)
{
    local targetX = target.getXPos();  // ??��對象?�X?�標
    local targetY = target.getYPos();  // ??��對象?�Y?�標
    local targetZ = target.getZPos();  // ??��對象?�Z?�標

    local offsetX = (radius * sq_Sin(sq_ToRadian(angle.tofloat()))).tointeger();  // X軸方?�的?�移??
    local offsetY = (radius * sq_Cos(sq_ToRadian(angle.tofloat())) * angle1).tointeger();  // Y軸方?�的?�移??

    local offsetZ = 0;

    if (angle < 90)
        offsetZ = (-1) * (offset / 2.0) * (angle / 90.0);
    else if (angle >= 90 && angle < 180)
        offsetZ = (-1) * (offset / 2.0) * (angle / 90.0);
    else if (angle >= 180 && angle < 270)
        offsetZ = -offset * 2 - (-1) * (offset / 2.0) * (angle / 90.0);
    else if (angle >= 270 && angle <= 360)
        offsetZ = -offset * 2 - (-1) * (offset / 2.0) * (angle / 90.0);

    local axisX = targetX + offsetX;  // X軸的?�終位�?
    local axisY = targetY + offsetY;  // Y軸的?�終位�?
    local axisZ = targetZ + 60 + offset * sq_Cos(sq_ToRadian(45.0)).tointeger();  // Z軸的?�終位�?
										
    sq_setCurrentAxisPos(obj, 0, axisX);// 設置軸�?象的X軸位�?
    sq_setCurrentAxisPos(obj, 1, axisY);// 設置軸�?象的Y軸位�?
    sq_setCurrentAxisPos(obj, 2, axisZ);// 設置軸�?象的Z軸位�?

    return;
}


//?�擊?�後
function onAfterAttack_po_swordman798181423(obj, damager, boundingBox, isStuck)
{
        if (!obj)
        if(!obj) return;
		local skilltype = obj.getVar("skill").get_vector(0);
		switch(skilltype)//?�斷?�?�主要作?�就??��並特??
		{

			
			
		case 74:
					//?�命�?不是活動類對�?返回?�前?�數
					if(isStuck || !damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
					if(obj.getVar().is_obj_vector(damager))return;//?�擊?�了就不?�判??
					local state = obj.getState();//對象�?得到?��?
					if(state == STATE_STAY)
					{
						local objVar = obj.getVar();
						local Time = 1000;//得到第�?個值（?�制?�間�?
						
						if(sq_IsHoldable(obj, damager))
						{
							//得到對象身上?�ap
							local appendage = CNSquirrelAppendage.sq_GetAppendage(damager, "character/swordman/standalonewave/ap_wavespinarea.nut");
							//不存??
							if(!appendage)
							{
								//?�加ap
								local appendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, 74, true, "character/swordman/standalonewave/ap_wavespinarea.nut", true);
								//appendage.sq_SetValidTime(Time);//設置buff?�間
								sq_HoldAndDelayDie(damager, obj, true, true, true, 0, 300, ENUM_DIRECTION_NEUTRAL, appendage);//?�制且延?��?�?
								
								//?�數1：附?��?�?
								//?�數2：源對象 
								//?�數3：是??��??
								//?�數4：是??��?��?�?
								//?�數5：�?毀ap?�是??���?
								//?�數6：擊飛距�?
								//?�數7：擊飛高�?
								//?�數8：方??
								//?�數9：父ap （父ap?�毀則?�制ap也�?毀）

		
							}
						}
					}
					
		break;


		}

}


//�?��?�期事件，obj:?�效對象，timeEventIndex:?�期事件編號，timeEventCount:當前?�期事件?�行次數
function onTimeEvent_po_swordman798181423(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return;
	local skilltype = obj.getVar("skill").get_vector(0);
	switch(skilltype)//?�斷?�?�主要作?�就??��並特??
	{

		case 99:
				if(timeEventIndex == 0)
				{
					obj.resetHitObjectList();//?�置?�擊
				}
		break;

		case 74:
				if(timeEventIndex == 0)
				{
					obj.resetHitObjectList();//?�置?�擊
				}
				

		break;
	}
}


//ani結束??
function onEndCurrentAni_po_swordman798181423(obj)
{
	local skilltype = obj.getVar("skill").get_vector(0);
	local state = obj.getState();//對象�?得到?��?
	switch(skilltype)//?�斷?�?�主要作?�就??��並特??
	{
		case 62:
					if(state == STATE_STAY)
					{
						obj.sendStateOnlyPacket(STATE_DAMAGE);
					}

					else if(state == STATE_END)
					{
						sq_SendDestroyPacketPassiveObject(obj);//?�毀特??
					}
		break;

		case 99:
					if(state == STATE_STAY)
					{
						obj.sendStateOnlyPacket(STATE_DAMAGE);
					}
					else if(state == STATE_END)
					{
						sq_SendDestroyPacketPassiveObject(obj);//?�毀特??
					}

		break;

		case 74:

					if(state == STATE_DAMAGE)
					{
						
						sq_SendDestroyPacketPassiveObject(obj);//?�毀特??
					}

		break;
	}
}



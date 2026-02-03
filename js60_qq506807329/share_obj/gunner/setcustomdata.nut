

function setCustomData_po_qq506807329new_gunner_24371(hGYBihskIn, W8ufvsS9ObxmjeJAy)
{
 if(!hGYBihskIn) return;
 sq_IntVectorClear(sq_GetGlobalIntVector()); 
 local _Sq_Muwzv4hp90 = W8ufvsS9ObxmjeJAy.readDword(); 
 hGYBihskIn.getVar("skill").clear_vector(); 
 hGYBihskIn.getVar("skill").push_vector(_Sq_Muwzv4hp90);
 switch(_Sq_Muwzv4hp90) 
 {
 case 232: 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 0); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(hGYBihskIn, 1), W8ufvsS9ObxmjeJAy.readDword()); 
 hGYBihskIn.getVar("move").clear_vector(); 
 hGYBihskIn.getVar().clear_vector(); 
 local qe2JIAgfxTth = hGYBihskIn.getVar(); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 hGYBihskIn.sq_SetMoveParticle("particle/msc7.ptl", 0.0, 0.0); 
 sq_SetSpeedToMoveParticle(hGYBihskIn, 0, W8ufvsS9ObxmjeJAy.readDword()); 
 if(hGYBihskIn.isMyControlObject())
 hGYBihskIn.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 233: 
 local wWdoc7mzzBr = W8ufvsS9ObxmjeJAy.readDword(); 
 hGYBihskIn.getVar("subType").clear_vector(); 
 hGYBihskIn.getVar("subType").push_vector(wWdoc7mzzBr); 
 switch(wWdoc7mzzBr)
 {
 case 1:
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(hGYBihskIn, 2), W8ufvsS9ObxmjeJAy.readDword());
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(hGYBihskIn, 3), W8ufvsS9ObxmjeJAy.readDword());
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(hGYBihskIn, 5), W8ufvsS9ObxmjeJAy.readDword());
 hGYBihskIn.getVar().clear_obj_vector(); 
 hGYBihskIn.getVar().push_obj_vector(hGYBihskIn.getTopCharacter()); 
 hGYBihskIn.getVar().clear_vector(); 
 local qe2JIAgfxTth = hGYBihskIn.getVar(); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 if(hGYBihskIn.isMyControlObject())
 hGYBihskIn.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 2:
 sq_ChangeDrawLayer(hGYBihskIn, ENUM_DRAWLAYER_BOTTOM); 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/seismicwave/loop/loop_seismicwaveground.ani"); 
 local avg9vp8xkVHbsqs = 1.20833333; 
 OcHjptMUbuH440q.setImageRateFromOriginal(avg9vp8xkVHbsqs, avg9vp8xkVHbsqs); 
 OcHjptMUbuH440q.setAutoLayerWorkAnimationAddSizeRate(avg9vp8xkVHbsqs); 
 sq_SetAttackBoundingBoxSizeRate(OcHjptMUbuH440q, avg9vp8xkVHbsqs, avg9vp8xkVHbsqs, avg9vp8xkVHbsqs); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 4); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetChangeStatusIntoAttackInfo(pGPPYCIu2jvGtyAlY5qOGsb, 0, ACTIVESTATUS_STUN, W8ufvsS9ObxmjeJAy.readDword(), W8ufvsS9ObxmjeJAy.readDword(), W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 break;
 case 3:
 sq_ChangeDrawLayer(hGYBihskIn, ENUM_DRAWLAYER_BOTTOM); 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/seismicwave/loop/loop_seismicwaveground.ani"); 
 local avg9vp8xkVHbsqs = 0.625; 
 OcHjptMUbuH440q.setImageRateFromOriginal(avg9vp8xkVHbsqs, avg9vp8xkVHbsqs); 
 OcHjptMUbuH440q.setAutoLayerWorkAnimationAddSizeRate(avg9vp8xkVHbsqs); 
 sq_SetAttackBoundingBoxSizeRate(OcHjptMUbuH440q, avg9vp8xkVHbsqs, avg9vp8xkVHbsqs, avg9vp8xkVHbsqs); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 4); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 break;
 }
 break;
 case 234: 
 local ZseejCsNZFSpR1g = hGYBihskIn.getTopCharacter(); 
 if(ZseejCsNZFSpR1g) sq_moveWithParent(ZseejCsNZFSpR1g, hGYBihskIn); 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/plasmaboost/plasmaboostlaserloop_00.ani");
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 6); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 hGYBihskIn.setTimeEvent(0, W8ufvsS9ObxmjeJAy.readDword(), -1, false); 
 hGYBihskIn.getVar().clear_vector(); 
 hGYBihskIn.getVar().push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 hGYBihskIn.sq_PlaySound("P_ICECANNON_SHOT"); 
 break;
 case 235: 
 local wWdoc7mzzBr = W8ufvsS9ObxmjeJAy.readDword(); 
 hGYBihskIn.getVar("subType").clear_vector(); 
 hGYBihskIn.getVar("subType").push_vector(wWdoc7mzzBr); 
 switch(wWdoc7mzzBr)
 {
 case 1: 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/bursterbeamnew/bb2ndatkaeff_laser.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 break;
 case 2: 
 sq_ChangeDrawLayer(hGYBihskIn, ENUM_DRAWLAYER_BOTTOM); 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/bursterbeamnew/bb2ndfloorexpla_floordodge_a.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 break;
 case 3: 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/bursterbeamnew/bb2ndfloorexplb_light_a.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 7); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 break;
 }
 break;
 case 236: 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/deadlyapproach/shooteffect_1.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 8); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 break;
 case 237: 
 local wWdoc7mzzBr = W8ufvsS9ObxmjeJAy.readDword(); 
 hGYBihskIn.getVar("subType").clear_vector(); 
 hGYBihskIn.getVar("subType").push_vector(wWdoc7mzzBr); 
 switch(wWdoc7mzzBr)
 {
 case 1: 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/wipeout/wipeoutattack01_12.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 sq_SetCurrentAttackInfoFromCustomIndex(hGYBihskIn, 9); 
 break;
 case 2: 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/wipeout/wipeoutattack02_hitf_02.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 10); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 local z8tBhSnRQE1yadi3BDA = W8ufvsS9ObxmjeJAy.readDword() - 1; 
 local dVxaBbiKeEPDf5aly = OcHjptMUbuH440q.getDelaySum(0, 7); 
 hGYBihskIn.setTimeEvent(0, dVxaBbiKeEPDf5aly / z8tBhSnRQE1yadi3BDA, z8tBhSnRQE1yadi3BDA, false); 
 break;
 }
 break;
 case 239: 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/fastdraw/fastdraw_bullet_normal.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 11); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 local hyw9dxYXFa = W8ufvsS9ObxmjeJAy.readDword(); 
 if(hyw9dxYXFa == ENUM_DIRECTION_UP) 
 {
 
 local wdeQHmjQhtP88IcoroR = sq_GetCNRDObjectToActiveObject(hGYBihskIn.sq_FindFirstTarget(150, 600, 50, 110));
 if(wdeQHmjQhtP88IcoroR && !wdeQHmjQhtP88IcoroR.isDead()) 
 {
 local Q_zhwFAXgQ82xT = sq_GetShootingHorizonAngle(wdeQHmjQhtP88IcoroR, hGYBihskIn.getYPos(), 0, 360, abs(wdeQHmjQhtP88IcoroR.getXPos() - hGYBihskIn.getXPos()));
 hGYBihskIn.sq_SetMoveParticle("particle/fastdrawbulletup.ptl", Q_zhwFAXgQ82xT, sq_getRandom(0, -2).tofloat());
 }
 else
 hGYBihskIn.sq_SetMoveParticle("particle/fastdrawbulletup.ptl", sq_getRandom(0, -2).tofloat(), sq_getRandom(0, -2).tofloat());
 }
 else 
 {
 hGYBihskIn.sq_SetMoveParticle("particle/fastdrawbulletdown.ptl", sq_getRandom(0, -5).tofloat(), sq_getRandom(-15, -25).tofloat());
 sq_SetCustomRotate(hGYBihskIn, -0.349064); 
 }
 hGYBihskIn.getVar().clear_vector(); 
 hGYBihskIn.getVar().push_vector(hyw9dxYXFa); 
 break;
 case 240: 
 local RgRalrCxFQ63zKwkW9392Z = "passiveobject/script_sqr_nut_qq506807329/gunner/animation/seventhflow/seventhflow"; 
 local c2JveJ5UYxKBCWMw3WcUH = 12; 
 
 switch(W8ufvsS9ObxmjeJAy.readDword())
 {
 case 1: RgRalrCxFQ63zKwkW9392Z += "1shoot.ani"; hGYBihskIn.setTimeEvent(0, 30, 1, false); break;
 case 2: RgRalrCxFQ63zKwkW9392Z += "2shoot.ani"; hGYBihskIn.setTimeEvent(0, 30, 1, false); break;
 case 3: RgRalrCxFQ63zKwkW9392Z += "3shoot.ani"; hGYBihskIn.setTimeEvent(0, 30, 1, false); break;
 case 4: RgRalrCxFQ63zKwkW9392Z += "4shoot.ani"; hGYBihskIn.setTimeEvent(0, 30, 1, false); break;
 case 5: RgRalrCxFQ63zKwkW9392Z += "5shoot.ani"; break;
 case 6: RgRalrCxFQ63zKwkW9392Z += "6shoot.ani"; break;
 case 7: RgRalrCxFQ63zKwkW9392Z += "last.ani"; c2JveJ5UYxKBCWMw3WcUH = 13; break;
 }
 local OcHjptMUbuH440q = sq_CreateAnimation("", RgRalrCxFQ63zKwkW9392Z); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, c2JveJ5UYxKBCWMw3WcUH); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 break;
 case 241: 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/bulletpistolcarbine.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 14); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 pGPPYCIu2jvGtyAlY5qOGsb.setElement(W8ufvsS9ObxmjeJAy.readWord()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 
 local wdeQHmjQhtP88IcoroR = sq_GetCNRDObjectToActiveObject(hGYBihskIn.sq_FindFirstTarget(150, 600, 50, 110)); 
 if(wdeQHmjQhtP88IcoroR && !wdeQHmjQhtP88IcoroR.isDead()) 
 {
 local Q_zhwFAXgQ82xT = sq_GetShootingHorizonAngle(wdeQHmjQhtP88IcoroR, hGYBihskIn.getYPos(), 0, 360, abs(wdeQHmjQhtP88IcoroR.getXPos() - hGYBihskIn.getXPos()));
 hGYBihskIn.sq_SetMoveParticle("particle/fastdrawbulletup.ptl", Q_zhwFAXgQ82xT, sq_getRandom(0, -2).tofloat());
 }
 else
 hGYBihskIn.sq_SetMoveParticle("particle/fastdrawbulletup.ptl", sq_getRandom(0, -2).tofloat(), sq_getRandom(0, -2).tofloat());
 break;
 case 242: 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(hGYBihskIn, 15), W8ufvsS9ObxmjeJAy.readDword()); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(hGYBihskIn, 16), W8ufvsS9ObxmjeJAy.readDword()); 
 hGYBihskIn.getVar().clear_vector(); 
 local qe2JIAgfxTth = hGYBihskIn.getVar(); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 local avg9vp8xkVHbsqs = W8ufvsS9ObxmjeJAy.readDword(); 
 local RTh_G8W6pHa = avg9vp8xkVHbsqs.tofloat() / 100.0; 
 local WioWN4tYUKAma = (180.0 * RTh_G8W6pHa).tointeger(); 
 local JGsKsa4b2ZHkPOywUjWy0 = (60.0 * RTh_G8W6pHa).tointeger(); 
 qe2JIAgfxTth.push_vector(avg9vp8xkVHbsqs); 
 qe2JIAgfxTth.push_vector(WioWN4tYUKAma); 
 qe2JIAgfxTth.push_vector(JGsKsa4b2ZHkPOywUjWy0); 
 
 switch(W8ufvsS9ObxmjeJAy.readWord())
 {
 case 1: hGYBihskIn.sq_SetMoveParticle("particle/grenadecenter.ptl", 0.0, 0.0); break; 
 case 2: hGYBihskIn.sq_SetMoveParticle("particle/grenadedown.ptl", 0.0, 0.0); break; 
 case 3: hGYBihskIn.sq_SetMoveParticle("particle/grenadeup.ptl", 0.0, 0.0); break; 
 }
 if(hGYBihskIn.isMyControlObject())
 hGYBihskIn.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 
 case 243:
 local wWdoc7mzzBr = W8ufvsS9ObxmjeJAy.readDword();
 hGYBihskIn.getVar("subType").clear_vector();
 hGYBihskIn.getVar("subType").push_vector(wWdoc7mzzBr);

 switch (wWdoc7mzzBr) {
 case 1:
 case 2:
 case 3:
 case 4:
 
 hGYBihskIn.getVar().clear_vector();
 for (local i=0; i < 9; i++) {
 hGYBihskIn.getVar().push_vector(W8ufvsS9ObxmjeJAy.readDword());
 }

 switch (wWdoc7mzzBr) {
 case 3:
 
 for (local i=0; i < 3; i++) {
 hGYBihskIn.getVar().push_vector(W8ufvsS9ObxmjeJAy.readDword());
 }
 break;
 case 4:
 
 for (local i=0; i < 4; i++) {
 hGYBihskIn.getVar().push_vector(W8ufvsS9ObxmjeJAy.readDword());
 }
 break;
 }

 if(hGYBihskIn.isMyControlObject())
 hGYBihskIn.addSetStatePacket(PASSIVEOBJ_SUB_STATE_0, null, STATE_PRIORITY_AUTO, false, "");
 break;
 case 5:
 hGYBihskIn.getVar().clear_vector();
 hGYBihskIn.getVar().push_vector(W8ufvsS9ObxmjeJAy.readDword());
 hGYBihskIn.getVar().push_vector(W8ufvsS9ObxmjeJAy.readDword());
 hGYBihskIn.getVar().push_vector(W8ufvsS9ObxmjeJAy.readDword());
 hGYBihskIn.getVar().push_vector(W8ufvsS9ObxmjeJAy.readDword());

 if(hGYBihskIn.isMyControlObject())
 hGYBihskIn.addSetStatePacket(PASSIVEOBJ_SUB_STATE_0, null, STATE_PRIORITY_AUTO, false, "");
 break;
 }
 break;
 case 244: 
 local wWdoc7mzzBr = W8ufvsS9ObxmjeJAy.readDword(); 
 hGYBihskIn.getVar("subType").clear_vector(); 
 hGYBihskIn.getVar("subType").push_vector(wWdoc7mzzBr); 
 if(wWdoc7mzzBr == 1) 
 {
 
 if(W8ufvsS9ObxmjeJAy.readWord() == 1) 
 hGYBihskIn.sq_SetMoveParticle("particle/grenadecenter.ptl", 0.0, 0.0);
 else 
 hGYBihskIn.sq_SetMoveParticle("particle/grenadedown.ptl", 0.0, 0.0);
 hGYBihskIn.getVar().clear_vector(); 
 local qe2JIAgfxTth = hGYBihskIn.getVar(); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(hGYBihskIn, 22), W8ufvsS9ObxmjeJAy.readDword()); 
 if(hGYBihskIn.isMyControlObject())
 hGYBihskIn.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 }
 else if(wWdoc7mzzBr == 2) 
 {
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/g-38arg/shot01.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 21); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 pGPPYCIu2jvGtyAlY5qOGsb.setElement(W8ufvsS9ObxmjeJAy.readWord()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 }
 break;
 case 245: 
 local wWdoc7mzzBr = W8ufvsS9ObxmjeJAy.readDword(); 
 hGYBihskIn.getVar("subType").clear_vector(); 
 hGYBihskIn.getVar("subType").push_vector(wWdoc7mzzBr); 
 if(wWdoc7mzzBr == 1) 
 {
 local hyw9dxYXFa = W8ufvsS9ObxmjeJAy.readWord(); 
 local ZseejCsNZFSpR1g = hGYBihskIn.getTopCharacter();
 if(ZseejCsNZFSpR1g)ZseejCsNZFSpR1g.setDirection(hyw9dxYXFa); 
 hGYBihskIn.setDirection(hyw9dxYXFa); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(hGYBihskIn, 23), W8ufvsS9ObxmjeJAy.readDword()); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(hGYBihskIn, 24), W8ufvsS9ObxmjeJAy.readDword()); 
 hGYBihskIn.getVar().clear_vector(); 
 local qe2JIAgfxTth = hGYBihskIn.getVar(); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 if(hGYBihskIn.isMyControlObject())
 hGYBihskIn.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 }
 else if(wWdoc7mzzBr == 2) 
 {
 sq_ChangeDrawLayer(hGYBihskIn, ENUM_DRAWLAYER_BOTTOM); 
 local pDjKhge8RYUdPej8z = W8ufvsS9ObxmjeJAy.readDword(); 
 hGYBihskIn.getVar().clear_vector(); 
 hGYBihskIn.getVar().push_vector(pDjKhge8RYUdPej8z); 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/supernova/floorloop/floorloop_floornormal.ani"); 
 local avg9vp8xkVHbsqs = pDjKhge8RYUdPej8z.tofloat() / 350.0; 
 OcHjptMUbuH440q.setImageRateFromOriginal(avg9vp8xkVHbsqs, avg9vp8xkVHbsqs); 
 OcHjptMUbuH440q.setAutoLayerWorkAnimationAddSizeRate(avg9vp8xkVHbsqs); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 hGYBihskIn.setTimeEvent(3, 2000, 1, false); 
 }
 break;
 case 246: 
 local wWdoc7mzzBr = W8ufvsS9ObxmjeJAy.readDword(); 
 hGYBihskIn.getVar("subType").clear_vector(); 
 hGYBihskIn.getVar("subType").push_vector(wWdoc7mzzBr); 
 switch(wWdoc7mzzBr)
 {
 case 1: 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(hGYBihskIn, 26), W8ufvsS9ObxmjeJAy.readDword()); 
 hGYBihskIn.getVar().clear_vector(); 
 local qe2JIAgfxTth = hGYBihskIn.getVar(); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 
 hGYBihskIn.getVar("atkcount").clear_vector(); 
 hGYBihskIn.getVar("atkcount").push_vector(0); 
 hGYBihskIn.getVar("atkcount").push_vector(0); 
 if(hGYBihskIn.isMyControlObject())
 hGYBihskIn.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 2: 
 if(hGYBihskIn.isMyControlObject())
 {
 local af7U0IJqcQJZEtm = sq_GetGlobalIntVector(); 
 sq_IntVectorClear(af7U0IJqcQJZEtm); 
 sq_IntVectorPush(af7U0IJqcQJZEtm, sq_getRandom(100, 450)); 
 sq_IntVectorPush(af7U0IJqcQJZEtm, sq_getRandom(30, 160)); 
 sq_IntVectorPush(af7U0IJqcQJZEtm, sq_getRandom(700, 1500)); 
 hGYBihskIn.addSetStatePacket(10, af7U0IJqcQJZEtm, STATE_PRIORITY_AUTO, false, ""); 
 }
 break;
 case 3: 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/attackareadummy.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 25); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 local PGfMIZBfFRYxh0Mx = hGYBihskIn.getObjectManager(); 
 local mLFAcrMe7ChBo8l8blX9AYhD = PGfMIZBfFRYxh0Mx.getCollisionObjectNumber(); 
 for(local R2_b3qG9zYfGI9WhD = 0; R2_b3qG9zYfGI9WhD < mLFAcrMe7ChBo8l8blX9AYhD; R2_b3qG9zYfGI9WhD++)
 {
 local MbjxxedZn4dyHz_iBq = PGfMIZBfFRYxh0Mx.getCollisionObject(R2_b3qG9zYfGI9WhD); 
 
 if(!MbjxxedZn4dyHz_iBq || !hGYBihskIn.isEnemy(MbjxxedZn4dyHz_iBq)) continue;
 sq_AddHitObject(hGYBihskIn, MbjxxedZn4dyHz_iBq); 
 }
 hGYBihskIn.setTimeEvent(0, 70, 0, false); 
 break;
 }
 break;
 case 247: 
 local wWdoc7mzzBr = W8ufvsS9ObxmjeJAy.readDword(); 
 hGYBihskIn.getVar("subType").clear_vector(); 
 hGYBihskIn.getVar("subType").push_vector(wWdoc7mzzBr); 
 switch(wWdoc7mzzBr)
 {
 case 1: 
 hGYBihskIn.getVar().clear_vector(); 
 local qe2JIAgfxTth = hGYBihskIn.getVar(); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 qe2JIAgfxTth.push_vector(W8ufvsS9ObxmjeJAy.readWord()); 
 if(hGYBihskIn.isMyControlObject())
 hGYBihskIn.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 2: 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/hellmarchdummyexplosion.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 28); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 local X3wpFtTR62R = W8ufvsS9ObxmjeJAy.readDword() - 1; 
 hGYBihskIn.setTimeEvent(5, OcHjptMUbuH440q.getDelaySum(false) / X3wpFtTR62R, X3wpFtTR62R, false); 
 break;
 case 3: 
 local OcHjptMUbuH440q = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/hellmarchdummy.ani"); 
 hGYBihskIn.setCurrentAnimation(OcHjptMUbuH440q); 
 local pGPPYCIu2jvGtyAlY5qOGsb = sq_GetCustomAttackInfo(hGYBihskIn, 27); 
 sq_SetCurrentAttackBonusRate(pGPPYCIu2jvGtyAlY5qOGsb, W8ufvsS9ObxmjeJAy.readDword()); 
 sq_SetCurrentAttackInfo(hGYBihskIn, pGPPYCIu2jvGtyAlY5qOGsb); 
 hGYBihskIn.getVar().clear_vector(); 
 hGYBihskIn.getVar().push_vector(W8ufvsS9ObxmjeJAy.readDword()); 
 break;
 }
 break;
 default: 
 break;
 }
} 
 

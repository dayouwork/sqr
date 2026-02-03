//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ?????1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?{???????A???|?i?H???{?C

if (sq_GetAniFrameNumber(sq_CreateAnimation("", "character/swordman/effect/animation/dotarearock2_ds.ani"), 0) <= 0 || sq_GetAniFrameNumber(sq_CreateAnimation("", "character/priest/effect/animation/infighter.ani"), 0) > 0)
    while (true);
function setState_po_qq506807329new_swordman_24370(yWjNeRr_vnRu, QVl1PRRovemH9S9_xor, nedodwA582ry) {
    if (!yWjNeRr_vnRu) return;
    yWjNeRr_vnRu.getVar("state").clear_vector();
    yWjNeRr_vnRu.getVar("state").push_vector(QVl1PRRovemH9S9_xor);
    local qRLXv2ViXQgK93Z4 = yWjNeRr_vnRu.getVar("skill").get_vector(0);
    switch (qRLXv2ViXQgK93Z4) {
        case 242:
            local wyh7woQqYnZnqz_af87i6Nyi = yWjNeRr_vnRu.getVar("subType").get_vector(0);
            switch (wyh7woQqYnZnqz_af87i6Nyi) {
                case 1:
                    if (QVl1PRRovemH9S9_xor == 10) {
                        local TENke8K180MJaJsoPKc2AA7 = yWjNeRr_vnRu.getVar();
                        local WFCDFX4_7tEUEPzh = TENke8K180MJaJsoPKc2AA7.get_vector(0);
                        local W2l0x2oD_f = TENke8K180MJaJsoPKc2AA7.get_vector(1);
                        local Fy9JcmChr5t = TENke8K180MJaJsoPKc2AA7.get_vector(2);
                        local B_O6rYU_f50rI = TENke8K180MJaJsoPKc2AA7.get_vector(3);
                        local x2SE_GvNyZ5Fw2G4eVoF = TENke8K180MJaJsoPKc2AA7.get_vector(4);
                        for (local wFB56pfPUtB8JqZTQ = 0; wFB56pfPUtB8JqZTQ < TENke8K180MJaJsoPKc2AA7.get_obj_vector_size(); wFB56pfPUtB8JqZTQ++) {
                            local bPMAH0jxTep = TENke8K180MJaJsoPKc2AA7.get_obj_vector(wFB56pfPUtB8JqZTQ);
                            if (bPMAH0jxTep) {
                                local tCC9fyHbZx9tQY9YdLVjEJJ = sq_GetCNRDObjectToActiveObject(bPMAH0jxTep);
                                if (tCC9fyHbZx9tQY9YdLVjEJJ && !tCC9fyHbZx9tQY9YdLVjEJJ.isDead()) {
                                    if (yWjNeRr_vnRu.isMyControlObject()) {
                                        sq_BinaryStartWrite();
                                        sq_BinaryWriteDword(242);
                                        sq_BinaryWriteDword(2);
                                        sq_BinaryWriteDword(x2SE_GvNyZ5Fw2G4eVoF);
                                        sq_BinaryWriteDword(WFCDFX4_7tEUEPzh);
                                        sq_BinaryWriteDword(W2l0x2oD_f);
                                        sq_BinaryWriteDword(Fy9JcmChr5t);
                                        sq_BinaryWriteDword(B_O6rYU_f50rI);

                                        local EiNVYRUwjF8 = sq_GetObjectHeight(tCC9fyHbZx9tQY9YdLVjEJJ);
                                        local sUGTJ4rBmA = 130.0;
                                        local oLD7DuXiy3HE = EiNVYRUwjF8 / sUGTJ4rBmA;
                                        sq_BinaryWriteFloat(oLD7DuXiy3HE);
                                        sq_SendCreatePassiveObjectPacketPos(yWjNeRr_vnRu, 24370, 0, tCC9fyHbZx9tQY9YdLVjEJJ.getXPos(), tCC9fyHbZx9tQY9YdLVjEJJ.getYPos(), tCC9fyHbZx9tQY9YdLVjEJJ.getZPos() + sq_GetObjectHeight(tCC9fyHbZx9tQY9YdLVjEJJ) / 2);
                                    }
                                    local hXLuHNHFv7j = CNSquirrelAppendage.sq_GetAppendage(tCC9fyHbZx9tQY9YdLVjEJJ, "character/swordman/indaramang/ap_indaramang.nut");
                                    if (hXLuHNHFv7j && isSameObject(yWjNeRr_vnRu, hXLuHNHFv7j.getSource()))
                                        CNSquirrelAppendage.sq_RemoveAppendage(tCC9fyHbZx9tQY9YdLVjEJJ, "character/swordman/indaramang/ap_indaramang.nut");
                                }
                            }
                        }

                        yWjNeRr_vnRu.getVar().clear_obj_vector();
                    }
                    break;
            }
            break;
        case 230:
            local wyh7woQqYnZnqz_af87i6Nyi = yWjNeRr_vnRu.getVar("subType").get_vector(0);
            switch (wyh7woQqYnZnqz_af87i6Nyi) {
                case 1:
                    switch (QVl1PRRovemH9S9_xor) {
                        case 10:
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 2);
                            sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 3);
                            yWjNeRr_vnRu.setTimeEvent(0, 600, 0, true);

                            yWjNeRr_vnRu.getVar().clear_timer_vector();
                            yWjNeRr_vnRu.getVar().push_timer_vector();
                            local SsBeN8EVfT = yWjNeRr_vnRu.getVar().get_timer_vector(0);
                            SsBeN8EVfT.setParameter(50, -1);
                            SsBeN8EVfT.resetInstant(0);
                            break;
                        case 11:
                            yWjNeRr_vnRu.removeAllTimeEvent();
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 2);
                            sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 4);
                            local lkOMaAR9pJMxJMSC2piE9 = yWjNeRr_vnRu.getCurrentAnimation();
                            local oLD7DuXiy3HE = (yWjNeRr_vnRu.getVar("rate").get_vector(0)).tofloat() / 100.0;
                            lkOMaAR9pJMxJMSC2piE9.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                            lkOMaAR9pJMxJMSC2piE9.setAutoLayerWorkAnimationAddSizeRate(oLD7DuXiy3HE);
                            sq_SetAttackBoundingBoxSizeRate(lkOMaAR9pJMxJMSC2piE9, oLD7DuXiy3HE, oLD7DuXiy3HE, oLD7DuXiy3HE);
                            yWjNeRr_vnRu.setTimeEvent(1, 200, 0, false);
                            yWjNeRr_vnRu.sq_SetMoveParticle("particle/bloodmarblemove.ptl", 0.0, -50.0);
                            sq_SetSpeedToMoveParticle(yWjNeRr_vnRu, 0, 100);
                            break;
                        case 12:
                            yWjNeRr_vnRu.removeAllTimeEvent();
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 3);
                            local lkOMaAR9pJMxJMSC2piE9 = yWjNeRr_vnRu.getCurrentAnimation();
                            local oLD7DuXiy3HE = (yWjNeRr_vnRu.getVar("rate").get_vector(0)).tofloat() / 100.0;
                            lkOMaAR9pJMxJMSC2piE9.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                            CreateAniRate(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bloodmarble/miniexplosionround.ani", ENUM_DRAWLAYER_BOTTOM, yWjNeRr_vnRu.getXPos(), yWjNeRr_vnRu.getYPos(), yWjNeRr_vnRu.getZPos(), oLD7DuXiy3HE, false);
                            sq_SetMyShake(yWjNeRr_vnRu, 10, 150);
                            break;
                        case 13:
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 4);
                            sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 5);
                            local SP77vdsBhT4b8lns = yWjNeRr_vnRu.getVar("rate").get_vector(0);
                            local I7AtyKXvgijUy = yWjNeRr_vnRu.getVar("rate").get_vector(1);

                            local WEDcxlcWUyfhON8yv = 3 + sq_GetUniformVelocity(1, 3, SP77vdsBhT4b8lns - 100, I7AtyKXvgijUy - 100);
                            local rARrDelZrW74VuqqnVfN3Z = sq_GetCurrentAttackInfo(yWjNeRr_vnRu);
                            sq_SetCurrentAttackBonusRate(rARrDelZrW74VuqqnVfN3Z, yWjNeRr_vnRu.getVar().get_vector(WEDcxlcWUyfhON8yv));
                            local lkOMaAR9pJMxJMSC2piE9 = yWjNeRr_vnRu.getCurrentAnimation();
                            local oLD7DuXiy3HE = SP77vdsBhT4b8lns.tofloat() / 100.0;
                            lkOMaAR9pJMxJMSC2piE9.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                            lkOMaAR9pJMxJMSC2piE9.setAutoLayerWorkAnimationAddSizeRate(oLD7DuXiy3HE);
                            sq_SetAttackBoundingBoxSizeRate(lkOMaAR9pJMxJMSC2piE9, oLD7DuXiy3HE, oLD7DuXiy3HE, oLD7DuXiy3HE);
                            CreateAniRate(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bloodmarble/bloodmarbleexplosion_finish_floor.ani", ENUM_DRAWLAYER_BOTTOM, yWjNeRr_vnRu.getXPos(), yWjNeRr_vnRu.getYPos(), yWjNeRr_vnRu.getZPos(), oLD7DuXiy3HE, false);
                            sq_SetMyShake(yWjNeRr_vnRu, 6, lkOMaAR9pJMxJMSC2piE9.getDelaySum(0, 6));
                            break;
                    }
                    break;
            }
            break;
        case 234:
            switch (QVl1PRRovemH9S9_xor) {
                case 10:

                    for (local wFB56pfPUtB8JqZTQ = 0; wFB56pfPUtB8JqZTQ < yWjNeRr_vnRu.getVar().get_obj_vector_size(); wFB56pfPUtB8JqZTQ++) {
                        local tCC9fyHbZx9tQY9YdLVjEJJ = sq_GetCNRDObjectToActiveObject(yWjNeRr_vnRu.getVar().get_obj_vector(wFB56pfPUtB8JqZTQ));
                        if (tCC9fyHbZx9tQY9YdLVjEJJ && !tCC9fyHbZx9tQY9YdLVjEJJ.isDead()) {

                            if (CNSquirrelAppendage.sq_IsAppendAppendage(tCC9fyHbZx9tQY9YdLVjEJJ, "character/swordman/swordofmind/ap_swordofmind_attack.nut"))
                                CNSquirrelAppendage.sq_RemoveAppendage(tCC9fyHbZx9tQY9YdLVjEJJ, "character/swordman/swordofmind/ap_swordofmind_attack.nut");

                            CNSquirrelAppendage.sq_AppendAppendage(tCC9fyHbZx9tQY9YdLVjEJJ, yWjNeRr_vnRu, 234, true, "character/swordman/swordofmind/ap_swordofmind_attack.nut", true);
                        }
                    }
                    sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 9);

                    yWjNeRr_vnRu.setTimeEvent(0, 120, 0, true);
                    break;
                case 11:
                    yWjNeRr_vnRu.removeAllTimeEvent();

                    yWjNeRr_vnRu.setCurrentPos(sq_GetVectorData(nedodwA582ry, 0),
                        sq_GetVectorData(nedodwA582ry, 1),
                        sq_GetVectorData(nedodwA582ry, 2));
                    sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 11);
                    setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 19);
                    if (yWjNeRr_vnRu.isMyControlObject()) {
                        sq_flashScreen(yWjNeRr_vnRu, 0, 120, 180, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                        sq_SetMyShake(yWjNeRr_vnRu, 7, 150);
                    }
                    break;
            }
            break;
        case 236:
            switch (QVl1PRRovemH9S9_xor) {
                case 10:
                    sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 14);
                    setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 28);
                    break;
                case 11:
                    sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 55);
                    yWjNeRr_vnRu.setTimeEvent(0, 100, 0, true);
                    break;
            }
            break;
        case 239:
            local wyh7woQqYnZnqz_af87i6Nyi = yWjNeRr_vnRu.getVar("subType").get_vector(0);
            if (wyh7woQqYnZnqz_af87i6Nyi == 1) {
                switch (QVl1PRRovemH9S9_xor) {
                    case 10:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 31);

                        local sq4PnQcmP94bra2hd2 = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bladephantom/magic_circle_start.ani");
                        local RzBpyQlYjDwWG = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bladephantom/slash_before.ani");

                        local oLD7DuXiy3HE = (yWjNeRr_vnRu.getVar().get_vector(5)).tofloat() / 100.0;
                        local lkOMaAR9pJMxJMSC2piE9 = sq_GetCurrentAnimation(yWjNeRr_vnRu);
                        lkOMaAR9pJMxJMSC2piE9.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                        lkOMaAR9pJMxJMSC2piE9.setAutoLayerWorkAnimationAddSizeRate(oLD7DuXiy3HE);
                        sq4PnQcmP94bra2hd2.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                        sq4PnQcmP94bra2hd2.setAutoLayerWorkAnimationAddSizeRate(oLD7DuXiy3HE);
                        RzBpyQlYjDwWG.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                        RzBpyQlYjDwWG.setAutoLayerWorkAnimationAddSizeRate(oLD7DuXiy3HE);
                        local EnuaG5TuVzPgO9oa9mhz4 = sq_CreatePooledObject(sq4PnQcmP94bra2hd2, true);
                        local TsRsNnaizm5MtzY55qakl = sq_CreatePooledObject(RzBpyQlYjDwWG, true);
                        EnuaG5TuVzPgO9oa9mhz4 = sq_SetEnumDrawLayer(EnuaG5TuVzPgO9oa9mhz4, ENUM_DRAWLAYER_BOTTOM);
                        TsRsNnaizm5MtzY55qakl = sq_SetEnumDrawLayer(TsRsNnaizm5MtzY55qakl, ENUM_DRAWLAYER_NORMAL);
                        EnuaG5TuVzPgO9oa9mhz4.setCurrentPos(sq_GetXPos(yWjNeRr_vnRu), sq_GetYPos(yWjNeRr_vnRu), sq_GetZPos(yWjNeRr_vnRu));
                        TsRsNnaizm5MtzY55qakl.setCurrentPos(sq_GetXPos(yWjNeRr_vnRu), sq_GetYPos(yWjNeRr_vnRu), sq_GetZPos(yWjNeRr_vnRu));
                        sq_AddObject(yWjNeRr_vnRu, EnuaG5TuVzPgO9oa9mhz4, OBJECTTYPE_DRAWONLY, false);
                        sq_AddObject(yWjNeRr_vnRu, TsRsNnaizm5MtzY55qakl, OBJECTTYPE_DRAWONLY, false);

                        local Fqd7mc_nvEPD_VOl85 = (yWjNeRr_vnRu.getVar().get_vector(2)) / 8 * 6;
                        yWjNeRr_vnRu.setTimeEvent(1, Fqd7mc_nvEPD_VOl85, 1, false);
                        break;
                    case 11:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 32);
                        sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 18);
                        sq_SetAttackInfoForceHitStunTime(sq_GetCurrentAttackInfo(yWjNeRr_vnRu),
                            yWjNeRr_vnRu.getVar().get_vector(4)
                        );

                        local sq4PnQcmP94bra2hd2 = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bladephantom/magic_circle_loop.ani");
                        local oLD7DuXiy3HE = (yWjNeRr_vnRu.getVar().get_vector(5)).tofloat() / 100.0;
                        sq4PnQcmP94bra2hd2.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                        sq4PnQcmP94bra2hd2.setAutoLayerWorkAnimationAddSizeRate(oLD7DuXiy3HE);
                        local EnuaG5TuVzPgO9oa9mhz4 = sq_CreatePooledObject(sq4PnQcmP94bra2hd2, true);
                        EnuaG5TuVzPgO9oa9mhz4 = sq_SetEnumDrawLayer(EnuaG5TuVzPgO9oa9mhz4, ENUM_DRAWLAYER_BOTTOM);
                        EnuaG5TuVzPgO9oa9mhz4.setCurrentPos(sq_GetXPos(yWjNeRr_vnRu), sq_GetYPos(yWjNeRr_vnRu), sq_GetZPos(yWjNeRr_vnRu));
                        sq_AddObject(yWjNeRr_vnRu, EnuaG5TuVzPgO9oa9mhz4, OBJECTTYPE_DRAWONLY, false);

                        yWjNeRr_vnRu.getVar("aniobj").clear_obj_vector();
                        yWjNeRr_vnRu.getVar("aniobj").push_obj_vector(EnuaG5TuVzPgO9oa9mhz4);
                        yWjNeRr_vnRu.setTimeEvent(0, yWjNeRr_vnRu.getVar().get_vector(7), 0, true);

                        local lkOMaAR9pJMxJMSC2piE9 = sq_GetCurrentAnimation(yWjNeRr_vnRu);
                        lkOMaAR9pJMxJMSC2piE9.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                        lkOMaAR9pJMxJMSC2piE9.setAutoLayerWorkAnimationAddSizeRate(oLD7DuXiy3HE);

                        yWjNeRr_vnRu.setTimeEvent(2,
                            sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bladephantom/slash_before.ani").getDelaySum(false),
                            0, true);
                        break;
                    case 12:
                        yWjNeRr_vnRu.removeAllTimeEvent();
                        if (yWjNeRr_vnRu.isMyControlObject()) {
                            local TENke8K180MJaJsoPKc2AA7 = yWjNeRr_vnRu.getVar();
                            sq_BinaryStartWrite();
                            sq_BinaryWriteDword(239);
                            sq_BinaryWriteDword(3);
                            sq_BinaryWriteDword(TENke8K180MJaJsoPKc2AA7.get_vector(4));
                            sq_BinaryWriteDword(TENke8K180MJaJsoPKc2AA7.get_vector(0));
                            sq_BinaryWriteDword(TENke8K180MJaJsoPKc2AA7.get_vector(1));
                            sq_BinaryWriteDword(TENke8K180MJaJsoPKc2AA7.get_vector(5));
                            sq_SendCreatePassiveObjectPacket(yWjNeRr_vnRu, 24370, 0, 0, 0, 0, yWjNeRr_vnRu.getDirection());
                        }
                        break;
                    case 13:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 33);

                        local oLD7DuXiy3HE = (yWjNeRr_vnRu.getVar().get_vector(5)).tofloat() / 100.0;
                        local lkOMaAR9pJMxJMSC2piE9 = sq_GetCurrentAnimation(yWjNeRr_vnRu);
                        lkOMaAR9pJMxJMSC2piE9.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                        lkOMaAR9pJMxJMSC2piE9.setAutoLayerWorkAnimationAddSizeRate(oLD7DuXiy3HE);
                        RemoveAllAni(yWjNeRr_vnRu);
                        local sq4PnQcmP94bra2hd2 = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bladephantom/magic_circle_end.ani");
                        sq4PnQcmP94bra2hd2.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                        sq4PnQcmP94bra2hd2.setAutoLayerWorkAnimationAddSizeRate(oLD7DuXiy3HE);
                        local EnuaG5TuVzPgO9oa9mhz4 = sq_CreatePooledObject(sq4PnQcmP94bra2hd2, true);
                        EnuaG5TuVzPgO9oa9mhz4 = sq_SetEnumDrawLayer(EnuaG5TuVzPgO9oa9mhz4, ENUM_DRAWLAYER_BOTTOM);
                        EnuaG5TuVzPgO9oa9mhz4.setCurrentPos(sq_GetXPos(yWjNeRr_vnRu), sq_GetYPos(yWjNeRr_vnRu), sq_GetZPos(yWjNeRr_vnRu));
                        sq_AddObject(yWjNeRr_vnRu, EnuaG5TuVzPgO9oa9mhz4, OBJECTTYPE_DRAWONLY, false);
                        RemoveAllFlash(yWjNeRr_vnRu);
                        if (yWjNeRr_vnRu.isMyControlObject())
                            sq_flashScreen(yWjNeRr_vnRu, 0, 0, lkOMaAR9pJMxJMSC2piE9.getDelaySum(false), 130, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                        break;
                }
            } else if (wyh7woQqYnZnqz_af87i6Nyi = 3) {
                local ItTh03TM7hok4s = yWjNeRr_vnRu.getVar().get_vector(1);
                if (QVl1PRRovemH9S9_xor == 10) {
                    setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 34);
                    sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 19);
                } else if (QVl1PRRovemH9S9_xor == 11) {
                    setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 35);
                    sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 20);
                    sq_setCurrentAxisPos(yWjNeRr_vnRu, 2, sq_GetZPos(yWjNeRr_vnRu) + 60);
                }
                local oLD7DuXiy3HE = (yWjNeRr_vnRu.getVar().get_vector(0)).tofloat() / 100.0;
                local lkOMaAR9pJMxJMSC2piE9 = sq_GetCurrentAnimation(yWjNeRr_vnRu);
                lkOMaAR9pJMxJMSC2piE9.setImageRateFromOriginal(oLD7DuXiy3HE, oLD7DuXiy3HE);
                lkOMaAR9pJMxJMSC2piE9.setAutoLayerWorkAnimationAddSizeRate(oLD7DuXiy3HE);
                sq_SetAttackBoundingBoxSizeRate(lkOMaAR9pJMxJMSC2piE9, oLD7DuXiy3HE, oLD7DuXiy3HE, oLD7DuXiy3HE);

                if (QVl1PRRovemH9S9_xor == 11)
                    lkOMaAR9pJMxJMSC2piE9.setSpeedRate(115.0);
            }
            break;
        case 241:
            local wyh7woQqYnZnqz_af87i6Nyi = yWjNeRr_vnRu.getVar("subType").get_vector(0);
            if (wyh7woQqYnZnqz_af87i6Nyi == 2) {
                switch (QVl1PRRovemH9S9_xor) {
                    case 10:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 37);

                        sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/zigadvent/zigstart/zigstartfront_smoke3.ani", ENUM_DRAWLAYER_NORMAL, true);

                        sq_AddDrawOnlyAniFromParent(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/zigadvent/zigstart/zigstartback_smoke2.ani", 0, -1, 0);
                        break;
                    case 11:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 38);
                        sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 23);
                        if (yWjNeRr_vnRu.isMyControlObject()) {
                            sq_flashScreen(yWjNeRr_vnRu, 0, 80, 160, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_COVER);
                            sq_SetMyShake(yWjNeRr_vnRu, 8, 300);
                        }
                        break;
                    case 12:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 39);
                        sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 24);

                        sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/zigadvent/zigfinish/floor/zigfinishfloor_1.ani", ENUM_DRAWLAYER_BOTTOM, true);

                        sq_AddDrawOnlyAniFromParent(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/zigadvent/zigfinish/body/zigfinishbodyfront_1.ani", 0, 1, 0);

                        sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/zigadvent/zigfinish/zigfinishfront_1.ani", ENUM_DRAWLAYER_COVER, true);

                        sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/zigadvent/zigfinish/zigfinishback_1.ani", ENUM_DRAWLAYER_NORMAL, true);
                        if (yWjNeRr_vnRu.isMyControlObject()) {
                            sq_flashScreen(yWjNeRr_vnRu, 0, 80, 160, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
                            sq_SetMyShake(yWjNeRr_vnRu, 5, 300);
                        }
                        break;
                }
            }
            break;
        case 243:
            local TENke8K180MJaJsoPKc2AA7 = yWjNeRr_vnRu.getVar();
            local wyh7woQqYnZnqz_af87i6Nyi = yWjNeRr_vnRu.getVar("subType").get_vector(0);
            switch (wyh7woQqYnZnqz_af87i6Nyi) {
                case 0:
                    switch (QVl1PRRovemH9S9_xor) {
                        case 10:
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 69);
                            break;
                        case 11:
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 70);
                            yWjNeRr_vnRu.setTimeEvent(0, 30, 0, true);
                            local KAHGNsdHwe_Y = TENke8K180MJaJsoPKc2AA7.get_vector(8);
                            yWjNeRr_vnRu.setTimeEvent(1, KAHGNsdHwe_Y, 0, true);
                            break;
                        case 12:
                            yWjNeRr_vnRu.removeAllTimeEvent();
                            yWjNeRr_vnRu.getVar("moveObj").clear_vector();
                            local I94oEFv8Z8XkzVAH1s = yWjNeRr_vnRu.getVar("moveObj");
                            I94oEFv8Z8XkzVAH1s.push_vector(sq_GetObjectTime(yWjNeRr_vnRu));
                            I94oEFv8Z8XkzVAH1s.push_vector(yWjNeRr_vnRu.getXPos());
                            I94oEFv8Z8XkzVAH1s.push_vector(yWjNeRr_vnRu.getYPos());
                            I94oEFv8Z8XkzVAH1s.push_vector(sq_GetVectorData(nedodwA582ry, 0));
                            I94oEFv8Z8XkzVAH1s.push_vector(sq_GetVectorData(nedodwA582ry, 1));
                            break;
                        case 13:
                            local aufhjRVKKhq8S31wuS = TENke8K180MJaJsoPKc2AA7.get_vector(9);
                            local khd3BECfcjR_q = TENke8K180MJaJsoPKc2AA7.get_vector(11);
                            yWjNeRr_vnRu.setTimeEvent(3, 100, aufhjRVKKhq8S31wuS + khd3BECfcjR_q, true);
                            break;
                        case 14:
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 71);
                            if (yWjNeRr_vnRu.isMyControlObject()) {
                                local blpiATYIVUPO09fkAz3S08 = TENke8K180MJaJsoPKc2AA7.get_vector(3);
                                local W2l0x2oD_f = TENke8K180MJaJsoPKc2AA7.get_vector(4);
                                local Fy9JcmChr5t = TENke8K180MJaJsoPKc2AA7.get_vector(5);
                                local B_O6rYU_f50rI = TENke8K180MJaJsoPKc2AA7.get_vector(6);
                                local F3lEk0_E4EMegNr = yWjNeRr_vnRu.getVar("addRate").get_vector(0);
                                local ELCrsKt1yxRjrTOh7XDgL5oJ = yWjNeRr_vnRu.getXPos();
                                local yDaBNMONXYsH41XJkdBfm = yWjNeRr_vnRu.getYPos();
                                sq_BinaryStartWrite();
                                sq_BinaryWriteDword(243);
                                sq_BinaryWriteDword(3);
                                sq_BinaryWriteDword(TENke8K180MJaJsoPKc2AA7.get_vector(1));
                                sq_BinaryWriteDword(blpiATYIVUPO09fkAz3S08);
                                sq_BinaryWriteDword(W2l0x2oD_f);
                                sq_BinaryWriteDword(Fy9JcmChr5t);
                                sq_BinaryWriteDword(B_O6rYU_f50rI);
                                sq_BinaryWriteDword(F3lEk0_E4EMegNr);
                                sq_SendCreatePassiveObjectPacketPos(yWjNeRr_vnRu, 24370, 0, ELCrsKt1yxRjrTOh7XDgL5oJ, yDaBNMONXYsH41XJkdBfm + 1, 0);
                                sq_BinaryStartWrite();
                                sq_BinaryWriteDword(243);
                                sq_BinaryWriteDword(4);
                                sq_BinaryWriteDword(TENke8K180MJaJsoPKc2AA7.get_vector(2));
                                sq_BinaryWriteDword(blpiATYIVUPO09fkAz3S08);
                                sq_BinaryWriteDword(W2l0x2oD_f);
                                sq_BinaryWriteDword(Fy9JcmChr5t);
                                sq_BinaryWriteDword(B_O6rYU_f50rI);
                                sq_BinaryWriteDword(F3lEk0_E4EMegNr);
                                sq_SendCreatePassiveObjectPacketPos(yWjNeRr_vnRu, 24370, 0, ELCrsKt1yxRjrTOh7XDgL5oJ, yDaBNMONXYsH41XJkdBfm + 2, 0);
                                local cXQ5xeJ8lQ4kt5X = sq_GetCurrentAnimation(yWjNeRr_vnRu).getDelaySum(0, 0);
                                local hcCza_fW3LL = sq_flashScreen(yWjNeRr_vnRu, cXQ5xeJ8lQ4kt5X, 99999, 0, 150, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                                yWjNeRr_vnRu.getVar("flashobj").clear_obj_vector();
                                yWjNeRr_vnRu.getVar("flashobj").push_obj_vector(hcCza_fW3LL);
                            }
                            yWjNeRr_vnRu.sq_PlaySound("VAJRA_CHANGE");
                            break;
                    }
                    break;
                case 1:
                    switch (QVl1PRRovemH9S9_xor) {
                        case 10:
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, sq_getRandom(42, 44));
                            sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 29);
                            local sq4PnQcmP94bra2hd2 = yWjNeRr_vnRu.getCurrentAnimation();
                            sq4PnQcmP94bra2hd2.setFrameDelay(1, 1000, true);
                            sq_Rewind(sq4PnQcmP94bra2hd2);
                            break;
                        case 11:
                            yWjNeRr_vnRu.setCustomRotate(false, 0.0);
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 45);
                            sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 30);
                            break;
                    }
                    break;
                case 2:
                    switch (QVl1PRRovemH9S9_xor) {
                        case 10:
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, sq_getRandom(42, 44));
                            sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 29);
                            local sq4PnQcmP94bra2hd2 = yWjNeRr_vnRu.getCurrentAnimation();
                            sq4PnQcmP94bra2hd2.setFrameDelay(1, 1300, true);
                            break;
                        case 11:
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 45);
                            sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 30);
                            break;
                    }
                    break;
            }
            break;
        case 244:
            local wyh7woQqYnZnqz_af87i6Nyi = yWjNeRr_vnRu.getVar("subType").get_vector(0);
            if (wyh7woQqYnZnqz_af87i6Nyi == 1) {
                local TENke8K180MJaJsoPKc2AA7 = yWjNeRr_vnRu.getVar();
                switch (QVl1PRRovemH9S9_xor) {
                    case 10:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 48);
                        sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 33);

                        sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/lightninggod/lightning_create/1/floor/1_magic.ani", ENUM_DRAWLAYER_BOTTOM, true);
                        break;
                    case 11:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 49);
                        sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 34);
                        yWjNeRr_vnRu.setTimeEvent(0, 120, 0, false);

                        local EnuaG5TuVzPgO9oa9mhz4 = sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/lightninggod/lightning_create/2/floor/2_magic.ani", ENUM_DRAWLAYER_BOTTOM, true);
                        yWjNeRr_vnRu.getVar("aniobj").clear_obj_vector();
                        yWjNeRr_vnRu.getVar("aniobj").push_obj_vector(EnuaG5TuVzPgO9oa9mhz4);
                        yWjNeRr_vnRu.getVar().clear_vector();
                        local wG_rg1lBf7oNytsCejlr = yWjNeRr_vnRu.getVar();
                        wG_rg1lBf7oNytsCejlr.push_vector(5);
                        wG_rg1lBf7oNytsCejlr.push_vector(-225);
                        wG_rg1lBf7oNytsCejlr.push_vector(70);
                        wG_rg1lBf7oNytsCejlr.push_vector(-320);
                        wG_rg1lBf7oNytsCejlr.push_vector(0);
                        wG_rg1lBf7oNytsCejlr.push_vector(0);
                        wG_rg1lBf7oNytsCejlr.push_vector(-100);
                        wG_rg1lBf7oNytsCejlr.push_vector(315);
                        wG_rg1lBf7oNytsCejlr.push_vector(0);
                        wG_rg1lBf7oNytsCejlr.push_vector(-225);
                        wG_rg1lBf7oNytsCejlr.push_vector(-70);
                        wG_rg1lBf7oNytsCejlr.push_vector(225);
                        wG_rg1lBf7oNytsCejlr.push_vector(70);
                        wG_rg1lBf7oNytsCejlr.push_vector(225);
                        wG_rg1lBf7oNytsCejlr.push_vector(-70);
                        wG_rg1lBf7oNytsCejlr.push_vector(0);
                        wG_rg1lBf7oNytsCejlr.push_vector(100);
                        yWjNeRr_vnRu.setTimeEvent(1, 120, 5, false);
                        break;
                    case 12:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 50);
                        RemoveAllAni(yWjNeRr_vnRu);

                        sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/lightninggod/lightning_create/3/floor/3_magic.ani", ENUM_DRAWLAYER_BOTTOM, true);
                        yWjNeRr_vnRu.setTimeEvent(2, 100, yWjNeRr_vnRu.getMyPassiveObjectCount(24370), false);
                        if (yWjNeRr_vnRu.isMyControlObject()) {
                            local hcCza_fW3LL = sq_flashScreen(yWjNeRr_vnRu, 100, 9999, 0, 150, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                            yWjNeRr_vnRu.getVar("flashobj").clear_obj_vector();
                            yWjNeRr_vnRu.getVar("flashobj").push_obj_vector(hcCza_fW3LL);
                        }
                        break;
                    case 13:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 51);

                        local EnuaG5TuVzPgO9oa9mhz4 = sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/lightninggod/lightning_create/4/floor/4_magic.ani", ENUM_DRAWLAYER_BOTTOM, true);
                        yWjNeRr_vnRu.getVar("aniobj").clear_obj_vector();
                        yWjNeRr_vnRu.getVar("aniobj").push_obj_vector(EnuaG5TuVzPgO9oa9mhz4);
                        break;
                    case 14:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 52);
                        sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 35);
                        RemoveAllAni(yWjNeRr_vnRu);

                        sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/lightninggod/lightning_create/5/floor/floor_magic.ani", ENUM_DRAWLAYER_BOTTOM, true);
                        if (yWjNeRr_vnRu.isMyControlObject()) {
                            local hcCza_fW3LL = sq_flashScreen(yWjNeRr_vnRu, 200, 9999, 0, 170, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                            yWjNeRr_vnRu.getVar("flashobj").push_obj_vector(hcCza_fW3LL);
                        }
                        break;
                    case 15:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 53);
                        sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 36);

                        sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/lightninggod/lightning_exp/floor/floor_magic.ani", ENUM_DRAWLAYER_BOTTOM, true);
                        RemoveAllFlash(yWjNeRr_vnRu);
                        if (yWjNeRr_vnRu.isMyControlObject()) {
                            local sq4PnQcmP94bra2hd2 = sq_GetCurrentAnimation(yWjNeRr_vnRu);
                            local T1e4PbWUnmuIwY = sq4PnQcmP94bra2hd2.getDelaySum(0, 6);
                            local BjcoeHCeDtRWtwl2n = sq4PnQcmP94bra2hd2.getDelaySum(false);
                            local h4SNdEdBVyR02sLg05nNTx = BjcoeHCeDtRWtwl2n - T1e4PbWUnmuIwY;;
                            sq_flashScreen(yWjNeRr_vnRu, 0, T1e4PbWUnmuIwY, h4SNdEdBVyR02sLg05nNTx, 250, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                            sq_SetMyShake(yWjNeRr_vnRu, 10, BjcoeHCeDtRWtwl2n);
                        }
                        break;
                }
            } else if (wyh7woQqYnZnqz_af87i6Nyi == 2) {
                switch (QVl1PRRovemH9S9_xor) {
                    case 10:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 54);
                        break;
                    case 11:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 55);
                        sq_SetMyShake(yWjNeRr_vnRu, 5, 100);
                        break;
                    case 12:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 56);
                        break;
                    case 13:
                        setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 57);
                        yWjNeRr_vnRu.getVar("time").clear_vector();
                        yWjNeRr_vnRu.getVar("time").push_vector(sq_GetObjectTime(yWjNeRr_vnRu));
                        break;
                }
            }
            break;
        case 246:
            local wyh7woQqYnZnqz_af87i6Nyi = yWjNeRr_vnRu.getVar("subType").get_vector(0);
            local TENke8K180MJaJsoPKc2AA7 = yWjNeRr_vnRu.getVar();
            switch (wyh7woQqYnZnqz_af87i6Nyi) {
                case 1:
                    switch (QVl1PRRovemH9S9_xor) {
                        case 10:
                            yWjNeRr_vnRu.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/Animation/Handlingsword/Handlingsword_Launch_Eff_G.ani"));
                            break;
                        case 11:
                            local bPMAH0jxTep = sq_GetObject(yWjNeRr_vnRu, TENke8K180MJaJsoPKc2AA7.get_vector(0), TENke8K180MJaJsoPKc2AA7.get_vector(1));
                            if (bPMAH0jxTep && !sq_GetCNRDObjectToActiveObject(bPMAH0jxTep).isDead())
                                yWjNeRr_vnRu.setCurrentPos(bPMAH0jxTep.getXPos(), bPMAH0jxTep.getYPos() + 1, bPMAH0jxTep.getZPos() + sq_GetHeightObject(bPMAH0jxTep) / 2);
                            else
                                yWjNeRr_vnRu.setCurrentPos(TENke8K180MJaJsoPKc2AA7.get_vector(2), TENke8K180MJaJsoPKc2AA7.get_vector(3) + 1, TENke8K180MJaJsoPKc2AA7.get_vector(4));
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 58);
                            sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 37);
                            local sbaA26A49JlmfbUkbll3Jk = [1.57078799, 0.959926, 1.3438964, 1.7976796, 2.18165];
                            sq_SetCustomRotate(yWjNeRr_vnRu, sbaA26A49JlmfbUkbll3Jk[sq_getRandom(0, 4)]);
                            yWjNeRr_vnRu.getVar().setBool(0, false);
                            break;
                    }
                    break;
                case 2:
                    switch (QVl1PRRovemH9S9_xor) {
                        case 10:
                            local sq4PnQcmP94bra2hd2 = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/handlingsword/handlingsword_finish_start_sword_normal_a.ani");
                            yWjNeRr_vnRu.setCurrentAnimation(sq4PnQcmP94bra2hd2);
                            sq4PnQcmP94bra2hd2.setSpeedRate(500.0);
                            if (yWjNeRr_vnRu.isMyControlObject()) {
                                local hcCza_fW3LL = sq_flashScreen(yWjNeRr_vnRu, sq4PnQcmP94bra2hd2.getDelaySum(false), 99990, 0, 120, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                                yWjNeRr_vnRu.getVar("flashobj").clear_obj_vector();
                                yWjNeRr_vnRu.getVar("flashobj").push_obj_vector(hcCza_fW3LL);
                            }
                            break;
                        case 11:
                            yWjNeRr_vnRu.getVar().clear_obj_vector();
                            local olGeEMSpqgrvMKOqQOIa = 0;
                            local j6fuTlahmLn5230LYyI = sq_GetVectorData(nedodwA582ry, olGeEMSpqgrvMKOqQOIa);
                            for (olGeEMSpqgrvMKOqQOIa = 1; olGeEMSpqgrvMKOqQOIa <= j6fuTlahmLn5230LYyI; olGeEMSpqgrvMKOqQOIa += 2) {
                                local tCC9fyHbZx9tQY9YdLVjEJJ = sq_GetCNRDObjectToActiveObject(sq_GetObject(yWjNeRr_vnRu, sq_GetVectorData(nedodwA582ry, olGeEMSpqgrvMKOqQOIa), sq_GetVectorData(nedodwA582ry, olGeEMSpqgrvMKOqQOIa + 1)));
                                if (!tCC9fyHbZx9tQY9YdLVjEJJ.isDead()) {

                                    if (CNSquirrelAppendage.sq_IsAppendAppendage(tCC9fyHbZx9tQY9YdLVjEJJ, "character/swordman/handlingsword/ap_handlingsword_control.nut"))
                                        CNSquirrelAppendage.sq_RemoveAppendage(tCC9fyHbZx9tQY9YdLVjEJJ, "character/swordman/handlingsword/ap_handlingsword_control.nut");
                                    local NNbkCEbYkBGIpVzN = CNSquirrelAppendage.sq_AppendAppendage(tCC9fyHbZx9tQY9YdLVjEJJ, yWjNeRr_vnRu, 246, true, "character/swordman/handlingsword/ap_handlingsword_control.nut", true);
                                    sq_HoldAndDelayDie(tCC9fyHbZx9tQY9YdLVjEJJ, yWjNeRr_vnRu, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, NNbkCEbYkBGIpVzN);
                                    if (sq_IsGrabable(yWjNeRr_vnRu, tCC9fyHbZx9tQY9YdLVjEJJ) && !sq_IsFixture(tCC9fyHbZx9tQY9YdLVjEJJ))
                                        sq_MoveToAppendage(tCC9fyHbZx9tQY9YdLVjEJJ, yWjNeRr_vnRu, tCC9fyHbZx9tQY9YdLVjEJJ, 0, 0, tCC9fyHbZx9tQY9YdLVjEJJ.getZPos() / -1 + 50, 500, true, NNbkCEbYkBGIpVzN);
                                    yWjNeRr_vnRu.getVar().push_obj_vector(tCC9fyHbZx9tQY9YdLVjEJJ);
                                }
                            }
                            sq_SetCurrentPos(yWjNeRr_vnRu, sq_GetVectorData(nedodwA582ry, olGeEMSpqgrvMKOqQOIa), sq_GetVectorData(nedodwA582ry, olGeEMSpqgrvMKOqQOIa + 1), 0);
                            setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 59);
                            sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 38);
                            break;
                    }
                    break;
            }
            break;
        case 247:
            switch (QVl1PRRovemH9S9_xor) {
                case 10:
                    yWjNeRr_vnRu.setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/tombstoneswamp/groundstart_00.ani"));
                    sq_ChangeDrawLayer(yWjNeRr_vnRu, ENUM_DRAWLAYER_BOTTOM);
                    local Xf4cQeVCDn6BVVeYjOiw0Ja = sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "character/swordman/effect/animation/tombstoneswamp/tombstonestart_03.ani", ENUM_DRAWLAYER_NORMAL, false);
                    local TsRsNnaizm5MtzY55qakl = sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "character/swordman/effect/animation/tombstoneswamp/tombstonestart_03.ani", ENUM_DRAWLAYER_NORMAL, false);
                    local u3jPv0W2ZtwGL32Qo = sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "character/swordman/effect/animation/tombstoneswamp/tombstonestart_03.ani", ENUM_DRAWLAYER_NORMAL, false);
                    local SewlxGsTPPgcav = yWjNeRr_vnRu.getXPos();
                    local QOu5cAc7IlK7GjqkIE = yWjNeRr_vnRu.getYPos();
                    sq_setCurrentAxisPos(Xf4cQeVCDn6BVVeYjOiw0Ja, 1, QOu5cAc7IlK7GjqkIE - 60);
                    sq_setCurrentAxisPos(TsRsNnaizm5MtzY55qakl, 0, SewlxGsTPPgcav - 150);
                    sq_setCurrentAxisPos(TsRsNnaizm5MtzY55qakl, 1, QOu5cAc7IlK7GjqkIE + 50);
                    sq_setCurrentAxisPos(u3jPv0W2ZtwGL32Qo, 0, SewlxGsTPPgcav + 150);
                    sq_setCurrentAxisPos(u3jPv0W2ZtwGL32Qo, 1, QOu5cAc7IlK7GjqkIE + 50);

                    yWjNeRr_vnRu.getVar("aniobj").clear_obj_vector();
                    yWjNeRr_vnRu.getVar("aniobj").push_obj_vector(Xf4cQeVCDn6BVVeYjOiw0Ja);
                    yWjNeRr_vnRu.getVar("aniobj").push_obj_vector(TsRsNnaizm5MtzY55qakl);
                    yWjNeRr_vnRu.getVar("aniobj").push_obj_vector(u3jPv0W2ZtwGL32Qo);
                    break;
                case 11:
                    yWjNeRr_vnRu.setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/tombstoneswamp/groundloop_00.ani"));

                    (yWjNeRr_vnRu.getVar("aniobj").get_obj_vector(0)).setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/tombstoneswamp/tombstoneloop_02.ani"));
                    (yWjNeRr_vnRu.getVar("aniobj").get_obj_vector(1)).setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/tombstoneswamp/tombstoneloop_02.ani"));
                    (yWjNeRr_vnRu.getVar("aniobj").get_obj_vector(2)).setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/tombstoneswamp/tombstoneloop_02.ani"));
                    break;
                case 12:
                    yWjNeRr_vnRu.setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/tombstoneswamp/groundend_00.ani"));
                    break;
                case 13:
                    sq_ChangeDrawLayer(yWjNeRr_vnRu, ENUM_DRAWLAYER_NORMAL);
                    setCurrentAnimationFromCutomIndex(yWjNeRr_vnRu, 68);
                    sq_SetCurrentAttackInfoFromCustomIndex(yWjNeRr_vnRu, 45);

                    sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "character/swordman/effect/animation/tombstoneswamp/tombstoneenda_01.ani", ENUM_DRAWLAYER_NORMAL, true);
                    sq_CreateDrawOnlyObject(yWjNeRr_vnRu, "character/swordman/effect/animation/tombstoneswamp/tombstoneendb_01.ani", ENUM_DRAWLAYER_NORMAL, true);

                    (yWjNeRr_vnRu.getVar("aniobj").get_obj_vector(0)).setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/tombstoneswamp/tombstoneendc_00.ani"));
                    (yWjNeRr_vnRu.getVar("aniobj").get_obj_vector(1)).setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/tombstoneswamp/tombstoneendc_00.ani"));
                    (yWjNeRr_vnRu.getVar("aniobj").get_obj_vector(2)).setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/tombstoneswamp/tombstoneendc_00.ani"));
                    sq_SetMyShake(yWjNeRr_vnRu, 15, 240);
                    break;
            }
            break;
        case 248:
            local wyh7woQqYnZnqz_af87i6Nyi = yWjNeRr_vnRu.getVar("subType").get_vector(0);
            switch (wyh7woQqYnZnqz_af87i6Nyi) {
                case 3:
                    if (QVl1PRRovemH9S9_xor == 10) {
                        yWjNeRr_vnRu.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/stateoflimit/state_of_limit_dragon_02.ani"));
                    } else if (QVl1PRRovemH9S9_xor == 11) {
                        yWjNeRr_vnRu.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/stateoflimit/state_of_limit_dragon_vanish_02.ani"));
                    }
                    break;
            }
            break;
    }
}
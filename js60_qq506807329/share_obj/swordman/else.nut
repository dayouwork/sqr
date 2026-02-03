//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ?????1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?{???????A???|?i?H???{?C

function onAttack_po_qq506807329new_swordman_24370(Owk6RPytXvy5zGk, J7Hod1214nTbIAi, yd1QFtR01dy4D, UwPyLJU02R8h145Ob9y1_6) {
    if (!Owk6RPytXvy5zGk) return 0;
    local ZnmcGi0DMytBlGkLlb6pg = Owk6RPytXvy5zGk.getVar("skill").get_vector(0);
    switch (ZnmcGi0DMytBlGkLlb6pg) {
        case 229:
            if (UwPyLJU02R8h145Ob9y1_6 || !J7Hod1214nTbIAi.isObjectType(OBJECTTYPE_ACTIVE)) return;
            if (Owk6RPytXvy5zGk.getVar().is_obj_vector(J7Hod1214nTbIAi)) return;
            Owk6RPytXvy5zGk.getVar().push_obj_vector(J7Hod1214nTbIAi);

            if (!CNSquirrelAppendage.sq_IsAppendAppendage(J7Hod1214nTbIAi, "character/swordman/bloodboom/ap_bloodboom.nut"))
                CNSquirrelAppendage.sq_RemoveAppendage(J7Hod1214nTbIAi, "character/swordman/bloodboom/ap_bloodboom.nut");
            CNSquirrelAppendage.sq_AppendAppendage(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, 229, true, "character/swordman/bloodboom/ap_bloodboom.nut", true);
            break;
        case 230:
            if (UwPyLJU02R8h145Ob9y1_6 || !J7Hod1214nTbIAi.isObjectType(OBJECTTYPE_ACTIVE)) return;
            local xrnVpH5JSLchZOpa = Owk6RPytXvy5zGk.getVar("subType").get_vector(0);
            switch (xrnVpH5JSLchZOpa) {
                case 2:
                    if (!sq_IsHoldable(Owk6RPytXvy5zGk, J7Hod1214nTbIAi)) return;
                    local D2KqqF8RC6iFxZGfhqdBZNw = Owk6RPytXvy5zGk.getParent();
                    if (!D2KqqF8RC6iFxZGfhqdBZNw) return;

                    local ixfk3VAm7YdunorjhohO = CNSquirrelAppendage.sq_GetAppendage(J7Hod1214nTbIAi, "character/swordman/bloodmarble/ap_bloodmarble.nut");

                    if (!ixfk3VAm7YdunorjhohO) {

                        ixfk3VAm7YdunorjhohO = CNSquirrelAppendage.sq_AppendAppendage(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, 230, true, "character/swordman/bloodmarble/ap_bloodmarble.nut", true);
                        sq_HoldAndDelayDie(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, ixfk3VAm7YdunorjhohO);
                    }

                    if (ixfk3VAm7YdunorjhohO) {
                        local euMO1zbBg0DLq1UjOQMdPY = ixfk3VAm7YdunorjhohO.getVar();
                        local WbJ7NBbQmzL6rhA1lrRPYQ = euMO1zbBg0DLq1UjOQMdPY.size_vector();

                        local zub0OPjf5fklqwdm = J7Hod1214nTbIAi.getXPos();
                        local ZkegoCl0Nnv95BwV7zKjBHK8 = J7Hod1214nTbIAi.getYPos();
                        local HAFNQJ6TRLr = 10;

                        local q4s4_SwCt0kyv2P = D2KqqF8RC6iFxZGfhqdBZNw.getXPos();
                        local i32Q4ovwY3gOjcz5B = D2KqqF8RC6iFxZGfhqdBZNw.getYPos();
                        local ygcsB4UtZDpnkb7Qx = D2KqqF8RC6iFxZGfhqdBZNw.getZPos();

                        local KTaPmqhVdzxPbso_Bs = (zub0OPjf5fklqwdm > q4s4_SwCt0kyv2P) ? zub0OPjf5fklqwdm + sq_getRandom(40, 80) : zub0OPjf5fklqwdm - sq_getRandom(40, 80);
                        local J7MCJjAZ7R = ZkegoCl0Nnv95BwV7zKjBHK8;
                        local YJ0XuaegJsV0OeA9yNykQS = 20 + 70;
                        for (local AlKPxoHiopcZTOT5MD = 0; AlKPxoHiopcZTOT5MD < WbJ7NBbQmzL6rhA1lrRPYQ; AlKPxoHiopcZTOT5MD += 11) {

                            if (euMO1zbBg0DLq1UjOQMdPY.get_vector(AlKPxoHiopcZTOT5MD) == -1) {
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD, 1);
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD + 1, ixfk3VAm7YdunorjhohO.getTimer().Get());
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD + 2, zub0OPjf5fklqwdm);
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD + 3, ZkegoCl0Nnv95BwV7zKjBHK8);
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD + 4, HAFNQJ6TRLr);
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD + 5, KTaPmqhVdzxPbso_Bs);
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD + 6, J7MCJjAZ7R);
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD + 7, YJ0XuaegJsV0OeA9yNykQS);
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD + 8, q4s4_SwCt0kyv2P);
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD + 9, i32Q4ovwY3gOjcz5B);
                                euMO1zbBg0DLq1UjOQMdPY.set_vector(AlKPxoHiopcZTOT5MD + 10, ygcsB4UtZDpnkb7Qx);
                                return;
                            }
                        }
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(1);
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(ixfk3VAm7YdunorjhohO.getTimer().Get());
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(zub0OPjf5fklqwdm);
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(ZkegoCl0Nnv95BwV7zKjBHK8);
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(HAFNQJ6TRLr);
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(KTaPmqhVdzxPbso_Bs);
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(J7MCJjAZ7R);
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(YJ0XuaegJsV0OeA9yNykQS);
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(q4s4_SwCt0kyv2P);
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(i32Q4ovwY3gOjcz5B);
                        euMO1zbBg0DLq1UjOQMdPY.push_vector(ygcsB4UtZDpnkb7Qx);
                        local WYL6uP6icVLwiHuakh = sq_GetCNRDObjectToCollisionObject(D2KqqF8RC6iFxZGfhqdBZNw);
                        if (WYL6uP6icVLwiHuakh) {

                            local S614TOrp5lWLiY1uCH = WYL6uP6icVLwiHuakh.getVar("rate");
                            local Y0g0psj7r3ggeUf = S614TOrp5lWLiY1uCH.get_vector(0);
                            local bcWrg2h0JC3 = S614TOrp5lWLiY1uCH.get_vector(1);
                            if (Y0g0psj7r3ggeUf < bcWrg2h0JC3)
                                S614TOrp5lWLiY1uCH.set_vector(0, Y0g0psj7r3ggeUf + S614TOrp5lWLiY1uCH.get_vector(2));
                        }
                    }
                    break;
            }
            break;
        case 236:
            if (UwPyLJU02R8h145Ob9y1_6 ||
                !J7Hod1214nTbIAi ||
                !J7Hod1214nTbIAi.isObjectType(OBJECTTYPE_ACTIVE)) return;
            J7Hod1214nTbIAi = sq_GetCNRDObjectToActiveObject(J7Hod1214nTbIAi);
            if (!J7Hod1214nTbIAi || J7Hod1214nTbIAi.isDead()) return;
            local Eymdc5HQa5OPtW0yO4 = Owk6RPytXvy5zGk.getVar("state").get_vector(0);
            switch (Eymdc5HQa5OPtW0yO4) {
                case 10:
                    if (sq_IsHoldable(Owk6RPytXvy5zGk, J7Hod1214nTbIAi)) {

                        if (CNSquirrelAppendage.sq_IsAppendAppendage(J7Hod1214nTbIAi, "character/swordman/flashcut/ap_flashcut.nut"))
                            CNSquirrelAppendage.sq_RemoveAppendage(J7Hod1214nTbIAi, "character/swordman/flashcut/ap_flashcut.nut");
                        local ixfk3VAm7YdunorjhohO = CNSquirrelAppendage.sq_AppendAppendage(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, 236, true, "character/swordman/flashcut/ap_flashcut.nut", true);

                        sq_HoldAndDelayDie(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, true, false, true, 400, 300, ENUM_DIRECTION_NEUTRAL, ixfk3VAm7YdunorjhohO);
                        Owk6RPytXvy5zGk.getVar().push_obj_vector(J7Hod1214nTbIAi);
                    }
                    break;
                case 11:
                    local Nc2Z6LFAfFZMG29pSv = Owk6RPytXvy5zGk.getVar().get_vector(0);
                    local ABUG2X8u_BXpkh02SYwia7J = [
                        "fcfinish01_eff_00.ani"
                        "fcfinish02_eff_00.ani"
                        "fcfinish03_eff_00.ani"
                        "fcfinish04_eff_00.ani"
                        "fcfinish05_eff_00.ani"
                    ];
                    local MkR9vk3kZh8Ri = (Nc2Z6LFAfFZMG29pSv > 0) ?
                        ABUG2X8u_BXpkh02SYwia7J[sq_getRandom(0, 3)]:
                        ABUG2X8u_BXpkh02SYwia7J[4];
                    local __MEGFzxkQG_hYQtnQ6l = sq_CreateAnimation("character/swordman/effect/animation/flashcut/", MkR9vk3kZh8Ri);
                    local Ui_SnZzj2ufS3YepPp3AcM = sq_CreatePooledObject(__MEGFzxkQG_hYQtnQ6l, true);
                    sq_SetCurrentDirection(Ui_SnZzj2ufS3YepPp3AcM, J7Hod1214nTbIAi.getDirection());
                    Ui_SnZzj2ufS3YepPp3AcM.setCurrentPos(J7Hod1214nTbIAi.getXPos(), J7Hod1214nTbIAi.getYPos() + 1, J7Hod1214nTbIAi.getZPos() + sq_GetObjectHeight(J7Hod1214nTbIAi) / 2);
                    Ui_SnZzj2ufS3YepPp3AcM = sq_SetEnumDrawLayer(Ui_SnZzj2ufS3YepPp3AcM, ENUM_DRAWLAYER_NORMAL);
                    sq_AddObject(Owk6RPytXvy5zGk, Ui_SnZzj2ufS3YepPp3AcM, OBJECTTYPE_DRAWONLY, false);
                    break;
            }
            break;
        case 238:
            local lv2hKTKmbG = sq_GetCurrentFrameIndex(Owk6RPytXvy5zGk);
            if (lv2hKTKmbG > 10)
                return;

            if (UwPyLJU02R8h145Ob9y1_6 ||
                !J7Hod1214nTbIAi.isObjectType(OBJECTTYPE_ACTIVE) ||
                Owk6RPytXvy5zGk.getVar().is_obj_vector(J7Hod1214nTbIAi)) return;

            if (sq_IsHoldable(Owk6RPytXvy5zGk, J7Hod1214nTbIAi)) {
                local xOMLuX03hpjys_fCJu3PpEt = Owk6RPytXvy5zGk.getVar().get_vector(1);
                local ixfk3VAm7YdunorjhohO = CNSquirrelAppendage.sq_GetAppendage(J7Hod1214nTbIAi, "character/swordman/slashofhell/ap_slashofhell.nut");
                if (!ixfk3VAm7YdunorjhohO) {
                    ixfk3VAm7YdunorjhohO = CNSquirrelAppendage.sq_AppendAppendage(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, 238, true, "character/swordman/slashofhell/ap_slashofhell.nut", true);
                    sq_HoldAndDelayDie(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, ixfk3VAm7YdunorjhohO);
                    ixfk3VAm7YdunorjhohO.getVar().clear_vector();
                }
                ixfk3VAm7YdunorjhohO.getVar().push_vector(ixfk3VAm7YdunorjhohO.getTimer().Get());
                ixfk3VAm7YdunorjhohO.getVar().push_vector(xOMLuX03hpjys_fCJu3PpEt);
                ixfk3VAm7YdunorjhohO.getVar().push_vector(sq_GetGroup(Owk6RPytXvy5zGk));
                ixfk3VAm7YdunorjhohO.getVar().push_vector(sq_GetUniqueId(Owk6RPytXvy5zGk));
                Owk6RPytXvy5zGk.getVar().push_obj_vector(J7Hod1214nTbIAi);
            }
            break;
        case 241:
            local xrnVpH5JSLchZOpa = Owk6RPytXvy5zGk.getVar("subType").get_vector(0);
            if (xrnVpH5JSLchZOpa == 2) {
                local Eymdc5HQa5OPtW0yO4 = Owk6RPytXvy5zGk.getVar("state").get_vector(0);
                if (Eymdc5HQa5OPtW0yO4 != 11) return;
                if (!J7Hod1214nTbIAi ||
                    !J7Hod1214nTbIAi.isObjectType(OBJECTTYPE_ACTIVE)) return;
                if (CNSquirrelAppendage.sq_IsAppendAppendage(J7Hod1214nTbIAi, "character/swordman/zigadvent/ap_zigadvent.nut")) return;

                if (sq_IsHoldable(Owk6RPytXvy5zGk, J7Hod1214nTbIAi)) {
                    local ixfk3VAm7YdunorjhohO = CNSquirrelAppendage.sq_AppendAppendage(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, 241, true, "character/swordman/zigadvent/ap_zigadvent.nut", true);

                    sq_HoldAndDelayDie(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, ixfk3VAm7YdunorjhohO);

                    sq_MoveToAppendage(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, Owk6RPytXvy5zGk, 0, 0, 0, 1000, true, ixfk3VAm7YdunorjhohO);
                    Owk6RPytXvy5zGk.getVar().push_obj_vector(J7Hod1214nTbIAi);
                }
            }
            break;
        case 243:

            if (!J7Hod1214nTbIAi ||
                UwPyLJU02R8h145Ob9y1_6 ||
                !J7Hod1214nTbIAi.isObjectType(OBJECTTYPE_ACTIVE) ||
                CNSquirrelAppendage.sq_IsAppendAppendage(J7Hod1214nTbIAi, "character/swordman/vajra/ap_vajra.nut")) return;
            local ixfk3VAm7YdunorjhohO = CNSquirrelAppendage.sq_AppendAppendage(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, 243, true, "character/swordman/vajra/ap_vajra.nut", true);
            ixfk3VAm7YdunorjhohO.getVar().clear_vector();
            ixfk3VAm7YdunorjhohO.getVar().push_vector(Owk6RPytXvy5zGk.getVar("addRate").get_vector(0));
            break;
        case 244:

            if (!J7Hod1214nTbIAi ||
                UwPyLJU02R8h145Ob9y1_6 ||
                !J7Hod1214nTbIAi.isObjectType(OBJECTTYPE_ACTIVE) ||
                CNSquirrelAppendage.sq_IsAppendAppendage(J7Hod1214nTbIAi, "character/swordman/lightninggod/ap_lightninggod.nut")) return;
            local ixfk3VAm7YdunorjhohO = CNSquirrelAppendage.sq_AppendAppendage(J7Hod1214nTbIAi, Owk6RPytXvy5zGk, 244, true, "character/swordman/lightninggod/ap_lightninggod.nut", true);
            ixfk3VAm7YdunorjhohO.getVar().clear_vector();
            ixfk3VAm7YdunorjhohO.getVar().push_vector(Owk6RPytXvy5zGk.getVar("addRate").get_vector(0));
            break;
        case 246:
            local xrnVpH5JSLchZOpa = Owk6RPytXvy5zGk.getVar("subType").get_vector(0);
            if (xrnVpH5JSLchZOpa == 1) {
                if (Owk6RPytXvy5zGk.getVar().getBool(0) == false) {
                    if (!J7Hod1214nTbIAi ||
                        UwPyLJU02R8h145Ob9y1_6 ||
                        !J7Hod1214nTbIAi.isObjectType(OBJECTTYPE_ACTIVE)) return;
                    Owk6RPytXvy5zGk.getVar().getBool(0, true);
                    local __MEGFzxkQG_hYQtnQ6l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/handlingsword/handlingsword_atk_eff_a.ani");
                    local Ui_SnZzj2ufS3YepPp3AcM = sq_CreatePooledObject(__MEGFzxkQG_hYQtnQ6l, true);
                    sq_SetCurrentDirection(Ui_SnZzj2ufS3YepPp3AcM, Owk6RPytXvy5zGk.getDirection());
                    Ui_SnZzj2ufS3YepPp3AcM.setCurrentPos(J7Hod1214nTbIAi.getXPos(), J7Hod1214nTbIAi.getYPos(), J7Hod1214nTbIAi.getZPos() + sq_GetHeightObject(J7Hod1214nTbIAi) / 2);
                    Ui_SnZzj2ufS3YepPp3AcM = sq_SetEnumDrawLayer(Ui_SnZzj2ufS3YepPp3AcM, ENUM_DRAWLAYER_NORMAL);
                    sq_AddObject(Owk6RPytXvy5zGk, Ui_SnZzj2ufS3YepPp3AcM, OBJECTTYPE_DRAWONLY, false);
                    local OfNZIddEf3HDuMLr6WWVyPt = [1.57078799, 1.396256, 1.134458];
                    sq_SetCustomRotate(Ui_SnZzj2ufS3YepPp3AcM, OfNZIddEf3HDuMLr6WWVyPt[sq_getRandom(0, 2)]);
                }
            }
            break;
    }
}

function onKeyFrameFlag_po_qq506807329new_swordman_24370(JDJewFyNha7uMICwBq, FrrG86XYmZgvTn3XEe5u1v) {
    if (!JDJewFyNha7uMICwBq) return false;
    local ZYsXueMSPUwxsm = JDJewFyNha7uMICwBq.getVar("skill").get_vector(0);
    switch (ZYsXueMSPUwxsm) {
        case 230:
            local A5i8U51HzOVGp_KXGtBd8GrR = JDJewFyNha7uMICwBq.getVar("subType").get_vector(0);
            if (A5i8U51HzOVGp_KXGtBd8GrR == 1) {
                local Y8YJl4PpRc0_ZKeH = JDJewFyNha7uMICwBq.getVar("state").get_vector(0);
                if (Y8YJl4PpRc0_ZKeH == 13 && FrrG86XYmZgvTn3XEe5u1v == 1 && JDJewFyNha7uMICwBq.isMyControlObject()) {
                    sq_SetMyShake(JDJewFyNha7uMICwBq, 60, 200);
                    sq_flashScreen(JDJewFyNha7uMICwBq, 0, 100, 0, 120, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                }
            }
            break;
        case 235:
            local A5i8U51HzOVGp_KXGtBd8GrR = JDJewFyNha7uMICwBq.getVar("subType").get_vector(0);
            switch (A5i8U51HzOVGp_KXGtBd8GrR) {
                case 2:
                    if (FrrG86XYmZgvTn3XEe5u1v == 1 && JDJewFyNha7uMICwBq.isMyControlObject())
                        sq_SetMyShake(JDJewFyNha7uMICwBq, 3, 50);
                    break;
            }
            break;
        case 238:
            if (FrrG86XYmZgvTn3XEe5u1v == 2) {
                sq_SetMyShake(JDJewFyNha7uMICwBq, 7, 720);
                local axIxKXCfAboV2o4CdD3 = JDJewFyNha7uMICwBq.getVar().get_vector(2);
                local Ka6FE8drDtl = sq_GetCurrentAnimation(JDJewFyNha7uMICwBq);
                local Zn8CMi2ZxZYInNJsWqWWCV = Ka6FE8drDtl.getDelaySum(2, 10);
                JDJewFyNha7uMICwBq.setTimeEvent(0, Zn8CMi2ZxZYInNJsWqWWCV / axIxKXCfAboV2o4CdD3, axIxKXCfAboV2o4CdD3, true);
            } else if (FrrG86XYmZgvTn3XEe5u1v == 1) {
                sq_SetCurrentAttackInfoFromCustomIndex(JDJewFyNha7uMICwBq, 17);
                local XfXZPnIWv4k5c99B5AwWVY = JDJewFyNha7uMICwBq.getVar().get_vector(0);
                local dTo0EWRLBCPub4ga = sq_GetCurrentAttackInfo(JDJewFyNha7uMICwBq);
                sq_SetCurrentAttackBonusRate(dTo0EWRLBCPub4ga, XfXZPnIWv4k5c99B5AwWVY);
            }
            break;
        case 239:
            local A5i8U51HzOVGp_KXGtBd8GrR = JDJewFyNha7uMICwBq.getVar("subType").get_vector(0);
            if (A5i8U51HzOVGp_KXGtBd8GrR == 3) {
                if (JDJewFyNha7uMICwBq.getVar("state").get_vector(0) == 10 && FrrG86XYmZgvTn3XEe5u1v == 1) {
                    JDJewFyNha7uMICwBq.resetHitObjectList();
                    sq_SetMyShake(JDJewFyNha7uMICwBq, 8, 50);
                } else if (JDJewFyNha7uMICwBq.getVar("state").get_vector(0) == 11 && FrrG86XYmZgvTn3XEe5u1v == 2) {
                    if (JDJewFyNha7uMICwBq.isMyControlObject()) {
                        sq_SetMyShake(JDJewFyNha7uMICwBq, 8, 400);
                        sq_flashScreen(JDJewFyNha7uMICwBq, 0, 100, 300, 200, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                    }
                }
            }
            break;
        case 240:
            if (FrrG86XYmZgvTn3XEe5u1v == 1) {
                sq_SetCurrentAttackInfoFromCustomIndex(JDJewFyNha7uMICwBq, 22);
                RemoveAllFlash(JDJewFyNha7uMICwBq);
                if (JDJewFyNha7uMICwBq.isMyControlObject()) {
                    sq_flashScreen(JDJewFyNha7uMICwBq, 0, 400, 400, 170, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                    sq_flashScreen(JDJewFyNha7uMICwBq, 50, 100, 50, 180, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                    sq_SetMyShake(JDJewFyNha7uMICwBq, 9, 200);
                }
            }
            break;
        case 241:
            local sMYtjn50ZecqDZELOhLGTbF = JDJewFyNha7uMICwBq.getVar();
            local A5i8U51HzOVGp_KXGtBd8GrR = JDJewFyNha7uMICwBq.getVar("subType").get_vector(0);
            if (A5i8U51HzOVGp_KXGtBd8GrR == 2) {
                local iXDOiujEOQpKdGlL = JDJewFyNha7uMICwBq.getVar("state").get_vector(0);
                switch (iXDOiujEOQpKdGlL) {
                    case 12:
                        if (JDJewFyNha7uMICwBq.isMyControlObject() && FrrG86XYmZgvTn3XEe5u1v == 10) {

                            sq_flashScreen(JDJewFyNha7uMICwBq, 640, 80, 0, 204, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);
                        } else if (FrrG86XYmZgvTn3XEe5u1v == 2) {

                            sq_SetCurrentAttackInfoFromCustomIndex(JDJewFyNha7uMICwBq, 25);

                            sq_CreateDrawOnlyObject(JDJewFyNha7uMICwBq, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/zigadvent/zigfinish/handgrapexplosion/explosinback_1.ani", ENUM_DRAWLAYER_NORMAL, true);

                            sq_CreateDrawOnlyObject(JDJewFyNha7uMICwBq, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/zigadvent/zigfinish/handgrapexplosion/explosinfront_1.ani", ENUM_DRAWLAYER_NORMAL, true);
                            if (JDJewFyNha7uMICwBq.isMyControlObject()) {
                                sq_flashScreen(JDJewFyNha7uMICwBq, 0, 80, 240, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_COVER);
                                sq_SetMyShake(JDJewFyNha7uMICwBq, 7, 500);
                            }

                            local dUwbzxAVRSeoWCJ2ln = JDJewFyNha7uMICwBq.getXPos();
                            local t6fufb3dcp0ama1Rf = JDJewFyNha7uMICwBq.getYPos();
                            local CIj2FYcrp7YxGCy = JDJewFyNha7uMICwBq.getZPos();
                            local HkLhG_h7yERjTMQolTmL63a = 380;
                            local G9rBI0v55RbQSNWXioFq = 110;
                            local tQsbf19dfH = 400;
                            local u9TTDzjt6bs0k0bx3YWGu = JDJewFyNha7uMICwBq.getObjectManager();
                            for (local AIQZha_dAOGF = 0; AIQZha_dAOGF < u9TTDzjt6bs0k0bx3YWGu.getCollisionObjectNumber(); AIQZha_dAOGF++) {
                                local UpB7HLm4cAQXbJb5 = u9TTDzjt6bs0k0bx3YWGu.getCollisionObject(AIQZha_dAOGF);
                                if (UpB7HLm4cAQXbJb5 &&
                                    UpB7HLm4cAQXbJb5.isObjectType(OBJECTTYPE_ACTIVE) &&
                                    JDJewFyNha7uMICwBq.isEnemy(UpB7HLm4cAQXbJb5) &&
                                    UpB7HLm4cAQXbJb5.isInDamagableState(JDJewFyNha7uMICwBq) &&
                                    sq_Abs(UpB7HLm4cAQXbJb5.getXPos() - dUwbzxAVRSeoWCJ2ln) <= HkLhG_h7yERjTMQolTmL63a &&
                                    sq_Abs(UpB7HLm4cAQXbJb5.getYPos() - t6fufb3dcp0ama1Rf) <= G9rBI0v55RbQSNWXioFq &&
                                    sq_Abs(UpB7HLm4cAQXbJb5.getZPos() - CIj2FYcrp7YxGCy) <= tQsbf19dfH) {
                                    local H1zMzN4X36yAFTrTnVw7 = sq_GetCNRDObjectToActiveObject(UpB7HLm4cAQXbJb5);

                                    if (!H1zMzN4X36yAFTrTnVw7.isDead())
                                        sq_SendHitObjectPacketWithNoStuck(JDJewFyNha7uMICwBq, UpB7HLm4cAQXbJb5, 0, 0, sq_GetObjectHeight(UpB7HLm4cAQXbJb5) / 2);
                                }
                            }
                        } else if (FrrG86XYmZgvTn3XEe5u1v == 4) {

                            local HBO4wB0MZxlu2VDax8 = JDJewFyNha7uMICwBq.getVar();
                            local XtSDpsO6duMCdM9 = JDJewFyNha7uMICwBq.getVar().get_obj_vector_size();
                            for (local AIQZha_dAOGF = 0; AIQZha_dAOGF < XtSDpsO6duMCdM9; AIQZha_dAOGF++) {
                                local ZTOCQ5iZBImQKaHpQ = HBO4wB0MZxlu2VDax8.get_obj_vector(AIQZha_dAOGF);
                                if (ZTOCQ5iZBImQKaHpQ)
                                    CNSquirrelAppendage.sq_RemoveAppendage(ZTOCQ5iZBImQKaHpQ, "character/swordman/zigadvent/ap_zigadvent.nut");
                            }
                        }
                        break;
                }
            }
            break;
        case 243:
            local A5i8U51HzOVGp_KXGtBd8GrR = JDJewFyNha7uMICwBq.getVar("subType").get_vector(0);
            local iXDOiujEOQpKdGlL = JDJewFyNha7uMICwBq.getVar("state").get_vector(0);
            switch (A5i8U51HzOVGp_KXGtBd8GrR) {
                case 0:
                    if (iXDOiujEOQpKdGlL == 14) {
                        if (JDJewFyNha7uMICwBq.isMyControlObject()) {
                            if (FrrG86XYmZgvTn3XEe5u1v == 1) {
                                local Zn8CMi2ZxZYInNJsWqWWCV = sq_GetCurrentAnimation(JDJewFyNha7uMICwBq).getDelaySum(18, 30);
                                sq_SetShake(JDJewFyNha7uMICwBq, 10, Zn8CMi2ZxZYInNJsWqWWCV);
                            } else if (FrrG86XYmZgvTn3XEe5u1v == 2) {
                                RemoveAllFlash(JDJewFyNha7uMICwBq);
                                local Ka6FE8drDtl = sq_GetCurrentAnimation(JDJewFyNha7uMICwBq);
                                local QooOOzum8IJGMn3Xs2C6L2t = Ka6FE8drDtl.getDelaySum(23, 24);
                                local LnbminerlLI8AlUR = Ka6FE8drDtl.getDelaySum(24, 25);
                                local TINuHeYfoUi = Ka6FE8drDtl.getDelaySum(25, 26);
                                sq_flashScreen(JDJewFyNha7uMICwBq, QooOOzum8IJGMn3Xs2C6L2t, LnbminerlLI8AlUR, TINuHeYfoUi, 150, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                            }
                        } else if (FrrG86XYmZgvTn3XEe5u1v == 2)
                            RemoveAllFlash(JDJewFyNha7uMICwBq);
                    }
                    break;
                case 1:
                case 2:

                    if (iXDOiujEOQpKdGlL == 10 && FrrG86XYmZgvTn3XEe5u1v == 1) {
                        sq_SetMyShake(JDJewFyNha7uMICwBq, 2, 50);
                        sq_CreateDrawOnlyObject(JDJewFyNha7uMICwBq, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/vajra/vajra_drop_bot_lightning.ani", ENUM_DRAWLAYER_NORMAL, true);
                        local Ka6FE8drDtl = sq_CreateDrawOnlyObject(JDJewFyNha7uMICwBq, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/vajra/vajra_bullet_finish.ani", ENUM_DRAWLAYER_BOTTOM, true);
                        JDJewFyNha7uMICwBq.getVar("aniobj").clear_obj_vector();
                        JDJewFyNha7uMICwBq.getVar("aniobj").push_obj_vector(Ka6FE8drDtl);
                    }
                    break;
            }
            break;
        case 244:
            local A5i8U51HzOVGp_KXGtBd8GrR = JDJewFyNha7uMICwBq.getVar("subType").get_vector(0);
            local iXDOiujEOQpKdGlL = JDJewFyNha7uMICwBq.getVar("state").get_vector(0);
            if (A5i8U51HzOVGp_KXGtBd8GrR == 1) {
                switch (iXDOiujEOQpKdGlL) {
                    case 10:
                        if (!JDJewFyNha7uMICwBq.isMyControlObject()) return;
                        if (FrrG86XYmZgvTn3XEe5u1v == 0)
                            sq_flashScreen(JDJewFyNha7uMICwBq, 200, 100, 100, 150, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                        else if (FrrG86XYmZgvTn3XEe5u1v == 1)
                            sq_SetMyShake(JDJewFyNha7uMICwBq, 4, 300);
                        break;
                    case 14:
                        if (FrrG86XYmZgvTn3XEe5u1v == 0)
                            JDJewFyNha7uMICwBq.stopTimeEvent(0);
                        break;
                }
            }
            break;
        case 246:
            local A5i8U51HzOVGp_KXGtBd8GrR = JDJewFyNha7uMICwBq.getVar("subType").get_vector(0);
            local iXDOiujEOQpKdGlL = JDJewFyNha7uMICwBq.getVar("state").get_vector(0);
            if (A5i8U51HzOVGp_KXGtBd8GrR == 2) {
                switch (iXDOiujEOQpKdGlL) {
                    case 10:
                        if (FrrG86XYmZgvTn3XEe5u1v == 1)
                            if (JDJewFyNha7uMICwBq.isMyControlObject())
                                sq_SetMyShake(JDJewFyNha7uMICwBq, 8, 200);
                        break;
                    case 11:
                        switch (FrrG86XYmZgvTn3XEe5u1v) {
                            case 10:
                                JDJewFyNha7uMICwBq.resetHitObjectList();
                                if (JDJewFyNha7uMICwBq.isMyControlObject())
                                    sq_SetMyShake(JDJewFyNha7uMICwBq, 2, 200);
                                break;
                            case 1:

                                if (JDJewFyNha7uMICwBq.isMyControlObject()) {

                                    sq_BinaryStartWrite();
                                    sq_BinaryWriteDword(246);
                                    sq_BinaryWriteDword(3);
                                    sq_BinaryWriteDword(JDJewFyNha7uMICwBq.getVar().get_vector(0));
                                    sq_BinaryWriteDword(JDJewFyNha7uMICwBq.getVar().get_vector(1));
                                    sq_SendCreatePassiveObjectPacket(JDJewFyNha7uMICwBq, 24370, 0, 0, 0, 0, JDJewFyNha7uMICwBq.getDirection());

                                    sq_BinaryStartWrite();
                                    sq_BinaryWriteWord(1);
                                    sq_SendChangeSkillEffectPacket(JDJewFyNha7uMICwBq, 246);
                                }
                                local xCa9J9QJx53PAL_wiWMSlRmR = JDJewFyNha7uMICwBq.getVar().get_obj_vector_size();
                                if (xCa9J9QJx53PAL_wiWMSlRmR > 0) {
                                    local sMYtjn50ZecqDZELOhLGTbF = JDJewFyNha7uMICwBq.getVar();
                                    for (local AIQZha_dAOGF = 0; AIQZha_dAOGF < xCa9J9QJx53PAL_wiWMSlRmR; AIQZha_dAOGF++) {
                                        local H1zMzN4X36yAFTrTnVw7 = sq_GetCNRDObjectToActiveObject(sMYtjn50ZecqDZELOhLGTbF.get_obj_vector(AIQZha_dAOGF));
                                        if (H1zMzN4X36yAFTrTnVw7 && !H1zMzN4X36yAFTrTnVw7.isDead()) {
                                            local tbvCDa9sUMzMTtw0W = CNSquirrelAppendage.sq_GetAppendage(H1zMzN4X36yAFTrTnVw7, "character/swordman/handlingsword/ap_handlingsword_control.nut");
                                            if (tbvCDa9sUMzMTtw0W)
                                                sq_MoveToAppendage(H1zMzN4X36yAFTrTnVw7, JDJewFyNha7uMICwBq, H1zMzN4X36yAFTrTnVw7, 0, 0, H1zMzN4X36yAFTrTnVw7.getZPos() / -1, 500, true, tbvCDa9sUMzMTtw0W);
                                        }
                                    }
                                }
                                break;
                        }
                        break;
                }
            } else if (A5i8U51HzOVGp_KXGtBd8GrR == 3) {
                switch (FrrG86XYmZgvTn3XEe5u1v) {
                    case 1:
                        JDJewFyNha7uMICwBq.resetHitObjectList();
                        if (JDJewFyNha7uMICwBq.isMyControlObject())
                            sq_SetMyShake(JDJewFyNha7uMICwBq, 12, 50);
                        break;
                    case 2:
                        sq_SetCurrentAttackInfoFromCustomIndex(JDJewFyNha7uMICwBq, 40);
                        if (JDJewFyNha7uMICwBq.isMyControlObject()) {
                            sq_SetMyShake(JDJewFyNha7uMICwBq, 8, 200);
                            sq_flashScreen(JDJewFyNha7uMICwBq, 50, 100, 50, 80, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                        }
                        break;
                    case 3:
                        if (JDJewFyNha7uMICwBq.isMyControlObject())
                            sq_SetMyShake(JDJewFyNha7uMICwBq, 4, 500);
                        break;
                    case 4:

                        if (JDJewFyNha7uMICwBq.isMyControlObject()) {
                            local Ob7SIYSGaSbLZCoeVWzMjOk = JDJewFyNha7uMICwBq.getParent();
                            if (Ob7SIYSGaSbLZCoeVWzMjOk)
                                Ob7SIYSGaSbLZCoeVWzMjOk.sendDestroyPacket(true);
                            sq_SetMyShake(JDJewFyNha7uMICwBq, 25, 500);
                            sq_flashScreen(JDJewFyNha7uMICwBq, 0, 500, 300, 130, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                        }
                        sq_SetCurrentAttackInfoFromCustomIndex(JDJewFyNha7uMICwBq, 41);
                        break;
                }
            }
            break;
    }
    return true;
}

function onTimeEvent_po_qq506807329new_swordman_24370(uOliCTsgFHg, FM75vZHloZ, k0m6P0C40njlM) {
    if (!uOliCTsgFHg) return false;
    local T6RuIxVx1ZujlbQadHyc8u = uOliCTsgFHg.getVar("skill").get_vector(0);
    switch (T6RuIxVx1ZujlbQadHyc8u) {
        case 243:
            switch (FM75vZHloZ) {
                case 0:
                    if (uOliCTsgFHg.getVar("state").get_vector(0) != 11) return true;
                    local EEfZAgcsb8yBDew = false;
                    local ciJMUJongcIeWrxOpS4 = uOliCTsgFHg.isMyControlObject();
                    local jEe6vnAorQG7weJtooU = sq_GetCNRDObjectToSQRCharacter(uOliCTsgFHg.getVar("moveObj").get_obj_vector(0));
                    if (jEe6vnAorQG7weJtooU && !jEe6vnAorQG7weJtooU.isDead()) {
                        local kJxyOpApYbT07bpG5Al7 = uOliCTsgFHg.getXPos();
                        local qaGIm1hfuj0 = uOliCTsgFHg.getYPos();
                        local zaz7BhrHjRI = jEe6vnAorQG7weJtooU.getXPos();
                        local J_TZ29mJmRpvUm8oaBh7TBDe = jEe6vnAorQG7weJtooU.getYPos();
                        local P8aypUfRLXmfvs7KqvA1Nk = sq_Abs(kJxyOpApYbT07bpG5Al7 - zaz7BhrHjRI);
                        local fCxxtQpLtk2f0tQ = sq_Abs(qaGIm1hfuj0 - J_TZ29mJmRpvUm8oaBh7TBDe);
                        if (P8aypUfRLXmfvs7KqvA1Nk > 0) {
                            local NVZGUQCHEouzj = P8aypUfRLXmfvs7KqvA1Nk / 80 + 1;

                            if (kJxyOpApYbT07bpG5Al7 > zaz7BhrHjRI) NVZGUQCHEouzj /= -1;
                            sq_setCurrentAxisPos(uOliCTsgFHg, 0, kJxyOpApYbT07bpG5Al7 + NVZGUQCHEouzj);
                        }
                        if (fCxxtQpLtk2f0tQ > 0) {
                            local aXrA4aHe92 = fCxxtQpLtk2f0tQ / 80 + 1;

                            if (qaGIm1hfuj0 > J_TZ29mJmRpvUm8oaBh7TBDe) aXrA4aHe92 /= -1;
                            sq_setCurrentAxisPos(uOliCTsgFHg, 1, qaGIm1hfuj0 + aXrA4aHe92);
                        }

                        uOliCTsgFHg.getVar("moveObj").set_vector(0, zaz7BhrHjRI);
                        uOliCTsgFHg.getVar("moveObj").set_vector(1, J_TZ29mJmRpvUm8oaBh7TBDe);
                        local waBzM6EQyF54TPU0YL = uOliCTsgFHg.getVar().get_vector(9);

                        if (!uOliCTsgFHg.isExistTimeEvent(1) && !uOliCTsgFHg.isExistTimeEvent(2) && waBzM6EQyF54TPU0YL > 0) {
                            local jJkry99uqukSFKyRuMdRwTZq = uOliCTsgFHg.getVar().get_vector(8);
                            uOliCTsgFHg.setTimeEvent(1, jJkry99uqukSFKyRuMdRwTZq + 1000, 0, false);
                        }
                    } else
                        EEfZAgcsb8yBDew = true;
                    local yHQ1gaqpePPW7 = uOliCTsgFHg.getVar().get_vector(7);
                    local jJJlpH2oth5j2pySUBuN = sq_GetObjectTime(uOliCTsgFHg);
                    if (jJJlpH2oth5j2pySUBuN >= yHQ1gaqpePPW7)
                        EEfZAgcsb8yBDew = true;

                    if (EEfZAgcsb8yBDew == true && ciJMUJongcIeWrxOpS4) {

                        local kmyFBikW7v28 = sq_GetGlobalIntVector();
                        sq_IntVectorClear(kmyFBikW7v28);
                        sq_IntVectorPush(kmyFBikW7v28, uOliCTsgFHg.getVar("moveObj").get_vector(0));
                        sq_IntVectorPush(kmyFBikW7v28, uOliCTsgFHg.getVar("moveObj").get_vector(1));
                        uOliCTsgFHg.addSetStatePacket(12, kmyFBikW7v28, STATE_PRIORITY_AUTO, false, "");
                    }
                    break;
                case 1:
                    if (!uOliCTsgFHg.isMyControlObject()) break;
                    local eGdeQfeHWwVNoJ = uOliCTsgFHg.getVar().get_vector(10);
                    local b3Ds9mMuQUd = sq_GetCNRDObjectToActiveObject(uOliCTsgFHg.sq_FindFirstTarget(-eGdeQfeHWwVNoJ, eGdeQfeHWwVNoJ, eGdeQfeHWwVNoJ, uOliCTsgFHg.getZPos()));
                    if (b3Ds9mMuQUd && !b3Ds9mMuQUd.isDead()) {
                        sq_BinaryStartWrite();
                        sq_BinaryWriteDword(1);
                        sq_BinaryWriteDword(sq_GetXPos(b3Ds9mMuQUd));
                        sq_BinaryWriteDword(sq_GetYPos(b3Ds9mMuQUd));
                        sq_SendChangeSkillEffectPacket(uOliCTsgFHg, 243);
                    }
                    break;
                case 2:
                    local YI6Z3oDikhzfXDpAf = uOliCTsgFHg.getVar();
                    local waBzM6EQyF54TPU0YL = YI6Z3oDikhzfXDpAf.get_vector(9);
                    if (waBzM6EQyF54TPU0YL > 0) {
                        if (uOliCTsgFHg.isMyControlObject()) {
                            local LE8coZUvQT2Wh = uOliCTsgFHg.getXPos();
                            local xyyZuKO6rn29dp4r = uOliCTsgFHg.getVar("atkPos").get_vector(0);
                            local IV939wt5l98KP6xayWlHUvU = uOliCTsgFHg.getVar("atkPos").get_vector(1);
                            local FgQl9vfldSjYygt40 = sq_ToRadian(
                                sq_ToDegree(
                                    sq_Atan2(sq_Abs(xyyZuKO6rn29dp4r - LE8coZUvQT2Wh).tofloat(), (uOliCTsgFHg.getZPos()).tofloat())
                                )
                            );
                            if (uOliCTsgFHg.getDirection() == ENUM_DIRECTION_LEFT) FgQl9vfldSjYygt40 /= -1;
                            if (LE8coZUvQT2Wh > xyyZuKO6rn29dp4r) FgQl9vfldSjYygt40 /= -1;
                            sq_BinaryStartWrite();
                            sq_BinaryWriteDword(243);
                            sq_BinaryWriteDword(1);
                            sq_BinaryWriteDword(xyyZuKO6rn29dp4r);
                            sq_BinaryWriteDword(IV939wt5l98KP6xayWlHUvU);
                            sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(0));
                            sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(3));
                            sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(4));
                            sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(5));
                            sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(6));
                            sq_BinaryWriteFloat(FgQl9vfldSjYygt40);
                            sq_BinaryWriteDword(uOliCTsgFHg.getVar("addRate").get_vector(0));
                            sq_SendCreatePassiveObjectPacket(uOliCTsgFHg, 24370, 0, 0, -1, 0, uOliCTsgFHg.getDirection());
                        }
                        YI6Z3oDikhzfXDpAf.set_vector(9, waBzM6EQyF54TPU0YL - 1);
                    }
                    break;
                case 3:
                    if (!uOliCTsgFHg.isMyControlObject()) break;
                    local YI6Z3oDikhzfXDpAf = uOliCTsgFHg.getVar();
                    sq_BinaryStartWrite();
                    sq_BinaryWriteDword(243);
                    sq_BinaryWriteDword(2);
                    sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(0));
                    sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(12));
                    sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(3));
                    sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(4));
                    sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(5));
                    sq_BinaryWriteDword(YI6Z3oDikhzfXDpAf.get_vector(6));
                    sq_BinaryWriteDword(uOliCTsgFHg.getVar("addRate").get_vector(0));
                    sq_SendCreatePassiveObjectPacket(uOliCTsgFHg, 24370, 0, sq_getRandom(-80, 80), sq_getRandom(-35, 35), 0, uOliCTsgFHg.getDirection());
                    break;
            }
            break;
        case 230:
            switch (FM75vZHloZ) {
                case 0:
                    if (uOliCTsgFHg.isMyControlObject()) {
                        sq_BinaryStartWrite();
                        sq_BinaryWriteDword(230);
                        sq_BinaryWriteDword(2);
                        sq_BinaryWriteDword(uOliCTsgFHg.getVar().get_vector(3));
                        sq_SendCreatePassiveObjectPacketPos(uOliCTsgFHg, 24370, 0, uOliCTsgFHg.getXPos(), uOliCTsgFHg.getYPos(), 0);
                    }
                    break;
                case 1:
                    uOliCTsgFHg.resetHitObjectList();
                    break;
            }
            break;
        case 234:
            switch (FM75vZHloZ) {
                case 0:
                    local HUxMIH5KffGXIMVcX9XsgUKB = uOliCTsgFHg.getVar().get_vector(1);
                    if (HUxMIH5KffGXIMVcX9XsgUKB > 0) {
                        uOliCTsgFHg.getVar().set_vector(1, HUxMIH5KffGXIMVcX9XsgUKB - 1);
                        if (uOliCTsgFHg.isMyControlObject()) {

                            for (local jhE4xztJZVXSvAAAi = 0; jhE4xztJZVXSvAAAi < uOliCTsgFHg.getVar().get_obj_vector_size(); jhE4xztJZVXSvAAAi++) {
                                local dWajiPJKlZEn7H = sq_GetCNRDObjectToActiveObject(uOliCTsgFHg.getVar().get_obj_vector(jhE4xztJZVXSvAAAi));
                                if (dWajiPJKlZEn7H && !dWajiPJKlZEn7H.isDead())
                                    sq_SendHitObjectPacket(uOliCTsgFHg, dWajiPJKlZEn7H, 0, 0, sq_GetObjectHeight(dWajiPJKlZEn7H) / 2);
                            }
                        }
                    } else if (HUxMIH5KffGXIMVcX9XsgUKB == 0) {
                        uOliCTsgFHg.getVar().set_vector(1, HUxMIH5KffGXIMVcX9XsgUKB - 1);
                        sq_SetCurrentAttackInfoFromCustomIndex(uOliCTsgFHg, 10);

                        for (local jhE4xztJZVXSvAAAi = 0; jhE4xztJZVXSvAAAi < uOliCTsgFHg.getVar().get_obj_vector_size(); jhE4xztJZVXSvAAAi++) {
                            local dWajiPJKlZEn7H = sq_GetCNRDObjectToActiveObject(uOliCTsgFHg.getVar().get_obj_vector(jhE4xztJZVXSvAAAi));
                            if (dWajiPJKlZEn7H && !dWajiPJKlZEn7H.isDead()) {
                                if (uOliCTsgFHg.isMyControlObject())
                                    sq_SendHitObjectPacket(uOliCTsgFHg, dWajiPJKlZEn7H, 0, 0, sq_GetObjectHeight(dWajiPJKlZEn7H) / 2);

                                local kH4t4daucla2u = CNSquirrelAppendage.sq_GetAppendage(dWajiPJKlZEn7H, "character/swordman/swordofmind/ap_swordofmind_attack.nut");

                                if (kH4t4daucla2u) {
                                    if (isSameObject(uOliCTsgFHg, kH4t4daucla2u.getSource()))
                                        kH4t4daucla2u.setValid(false);
                                }

                                local sI5z2A0kFrqyvoQbuZr = sq_CreateAnimation("", "character/swordman/effect/animation/swordofmind/last_hit.ani");
                                local myNva3JsEXiaVuXr99MEtZ = sq_CreatePooledObject(sI5z2A0kFrqyvoQbuZr, true);
                                sq_SetCurrentDirection(myNva3JsEXiaVuXr99MEtZ, uOliCTsgFHg.getDirection());
                                myNva3JsEXiaVuXr99MEtZ.setCurrentPos(dWajiPJKlZEn7H.getXPos(), dWajiPJKlZEn7H.getYPos(), dWajiPJKlZEn7H.getZPos() + sq_GetObjectHeight(dWajiPJKlZEn7H) / 2);
                                myNva3JsEXiaVuXr99MEtZ = sq_SetEnumDrawLayer(myNva3JsEXiaVuXr99MEtZ, ENUM_DRAWLAYER_NORMAL);
                                sq_AddObject(uOliCTsgFHg, myNva3JsEXiaVuXr99MEtZ, OBJECTTYPE_DRAWONLY, false);
                            }
                        }
                    } else if (uOliCTsgFHg.isMyControlObject()) {
                        if (!uOliCTsgFHg.getVar().getBool(0)) {
                            sq_SendDestroyPacketPassiveObject(uOliCTsgFHg);
                            return true;
                        }
                        local Z4HK1UMwkG = 0;
                        local iMPQ9_XYJXBJpygf = 0;
                        local yCWEQr6lcrHUTOJ = 0;
                        local Q8VxQ0_Pm49CtvERo = 0;

                        for (local jhE4xztJZVXSvAAAi = 0; jhE4xztJZVXSvAAAi < uOliCTsgFHg.getVar().get_obj_vector_size(); jhE4xztJZVXSvAAAi++) {
                            local dWajiPJKlZEn7H = sq_GetCNRDObjectToActiveObject(uOliCTsgFHg.getVar().get_obj_vector(jhE4xztJZVXSvAAAi));
                            if (dWajiPJKlZEn7H && !dWajiPJKlZEn7H.isDead()) {
                                local IQLNHXOc9hHMW = dWajiPJKlZEn7H.getHp();
                                if (IQLNHXOc9hHMW > Q8VxQ0_Pm49CtvERo) {

                                    Q8VxQ0_Pm49CtvERo = IQLNHXOc9hHMW;
                                    Z4HK1UMwkG = dWajiPJKlZEn7H.getXPos();
                                    iMPQ9_XYJXBJpygf = dWajiPJKlZEn7H.getYPos();
                                    yCWEQr6lcrHUTOJ = dWajiPJKlZEn7H.getZPos() + sq_GetObjectHeight(dWajiPJKlZEn7H) / 2;
                                }
                            }
                        }
                        if (Q8VxQ0_Pm49CtvERo != 0) {
                            local kmyFBikW7v28 = sq_GetGlobalIntVector();
                            sq_IntVectorClear(kmyFBikW7v28);
                            sq_IntVectorPush(kmyFBikW7v28, Z4HK1UMwkG);
                            sq_IntVectorPush(kmyFBikW7v28, iMPQ9_XYJXBJpygf);
                            sq_IntVectorPush(kmyFBikW7v28, yCWEQr6lcrHUTOJ);
                            uOliCTsgFHg.addSetStatePacket(11, kmyFBikW7v28, STATE_PRIORITY_AUTO, false, "");
                        } else
                            sq_SendDestroyPacketPassiveObject(uOliCTsgFHg);
                    }
                    break;
            }
            break;
        case 236:
            if (FM75vZHloZ == 0) {
                local eaPOuzT6fai72N = false;
                local HUxMIH5KffGXIMVcX9XsgUKB = uOliCTsgFHg.getVar().get_vector(0);
                if (HUxMIH5KffGXIMVcX9XsgUKB <= 0) {
                    removeAllAp_swordman_flashcut(uOliCTsgFHg);
                    sq_SetCurrentAttackInfoFromCustomIndex(uOliCTsgFHg, 56);
                    eaPOuzT6fai72N = true;
                }
                uOliCTsgFHg.sq_PlaySound("R_FLASHCUT_HIT");
                uOliCTsgFHg.getVar().set_vector(0, HUxMIH5KffGXIMVcX9XsgUKB - 1);
                if (uOliCTsgFHg.isMyControlObject()) {
                    local eKnNHdxyC5shE3Qf = uOliCTsgFHg.getVar();
                    local LTBZ36p0XE = eKnNHdxyC5shE3Qf.get_obj_vector_size();
                    if (LTBZ36p0XE <= 0)
                        sq_SendDestroyPacketPassiveObject(uOliCTsgFHg);
                    for (local jhE4xztJZVXSvAAAi = 0; jhE4xztJZVXSvAAAi < LTBZ36p0XE; jhE4xztJZVXSvAAAi++) {
                        local b3Ds9mMuQUd = sq_GetCNRDObjectToActiveObject(eKnNHdxyC5shE3Qf.get_obj_vector(jhE4xztJZVXSvAAAi));
                        if (b3Ds9mMuQUd && !b3Ds9mMuQUd.isDead())
                            sq_SendHitObjectPacket(uOliCTsgFHg, b3Ds9mMuQUd, 0, 0, sq_GetObjectHeight(b3Ds9mMuQUd) / 2);
                    }
                    if (eaPOuzT6fai72N == true)
                        sq_SendDestroyPacketPassiveObject(uOliCTsgFHg);
                }
            }
            break;
        case 238:
            if (FM75vZHloZ == 0)
                uOliCTsgFHg.resetHitObjectList();
            break;
        case 239:
            switch (FM75vZHloZ) {
                case 0:
                    local LzBA6YXE2elutGZ4yF = uOliCTsgFHg.getVar().get_vector(3);
                    local PRe97aPxeoL1enpUYZRK = uOliCTsgFHg.getVar().get_vector(6);

                    LzBA6YXE2elutGZ4yF = LzBA6YXE2elutGZ4yF - LzBA6YXE2elutGZ4yF / 4;
                    PRe97aPxeoL1enpUYZRK = PRe97aPxeoL1enpUYZRK - PRe97aPxeoL1enpUYZRK / 3;
                    local Z4HK1UMwkG = uOliCTsgFHg.getXPos();
                    local iMPQ9_XYJXBJpygf = uOliCTsgFHg.getYPos();
                    local yCWEQr6lcrHUTOJ = uOliCTsgFHg.getZPos();
                    for (local jhE4xztJZVXSvAAAi = 0; jhE4xztJZVXSvAAAi < 1; jhE4xztJZVXSvAAAi++) {
                        local YaKUL_c0WP = sq_getRandom(LzBA6YXE2elutGZ4yF / -1, LzBA6YXE2elutGZ4yF);
                        local HGe7QZF5QAm4X7jlvwgGe = sq_getRandom(PRe97aPxeoL1enpUYZRK / -1, PRe97aPxeoL1enpUYZRK);
                        local TWPiDv7qNSpm = (YaKUL_c0WP > 0) ? ENUM_DIRECTION_RIGHT : ENUM_DIRECTION_LEFT;

                        local sI5z2A0kFrqyvoQbuZr = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bladephantom/ghost_dash.ani");
                        local myNva3JsEXiaVuXr99MEtZ = sq_CreatePooledObject(sI5z2A0kFrqyvoQbuZr, true);
                        myNva3JsEXiaVuXr99MEtZ = sq_SetEnumDrawLayer(myNva3JsEXiaVuXr99MEtZ, ENUM_DRAWLAYER_NORMAL);
                        myNva3JsEXiaVuXr99MEtZ.setCurrentPos(Z4HK1UMwkG + YaKUL_c0WP,
                            iMPQ9_XYJXBJpygf + HGe7QZF5QAm4X7jlvwgGe - 40,
                            yCWEQr6lcrHUTOJ
                        );
                        sq_SetCurrentDirection(myNva3JsEXiaVuXr99MEtZ, TWPiDv7qNSpm);
                        sq_AddObject(uOliCTsgFHg, myNva3JsEXiaVuXr99MEtZ, OBJECTTYPE_DRAWONLY, false);
                    }
                    if (!uOliCTsgFHg.isMyControlObject()) break;
                    local qq8fpzXXonlse4Qw8ng1Uw = uOliCTsgFHg.getObjectManager();
                    for (local jhE4xztJZVXSvAAAi = 0; jhE4xztJZVXSvAAAi < qq8fpzXXonlse4Qw8ng1Uw.getCollisionObjectNumber(); jhE4xztJZVXSvAAAi++) {
                        local BBXefrTufo = qq8fpzXXonlse4Qw8ng1Uw.getCollisionObject(jhE4xztJZVXSvAAAi);
                        if (BBXefrTufo &&
                            BBXefrTufo.isObjectType(OBJECTTYPE_ACTIVE) &&
                            uOliCTsgFHg.isEnemy(BBXefrTufo) &&
                            BBXefrTufo.isInDamagableState(uOliCTsgFHg) &&
                            sq_Abs(BBXefrTufo.getXPos() - Z4HK1UMwkG) <= LzBA6YXE2elutGZ4yF &&
                            sq_Abs(BBXefrTufo.getYPos() - iMPQ9_XYJXBJpygf) <= PRe97aPxeoL1enpUYZRK &&
                            sq_Abs(BBXefrTufo.getZPos() - yCWEQr6lcrHUTOJ) <= 300) {
                            local dWajiPJKlZEn7H = sq_GetCNRDObjectToActiveObject(BBXefrTufo);
                            if (!dWajiPJKlZEn7H.isDead()) {
                                sq_SendHitObjectPacket(uOliCTsgFHg, BBXefrTufo, 0, 0, sq_GetObjectHeight(BBXefrTufo) / 2);
                            }
                        }
                    }
                    break;
                case 1:
                    if (uOliCTsgFHg.isMyControlObject())
                        uOliCTsgFHg.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
                    break;
                case 2:
                    uOliCTsgFHg.sq_PlaySound("PHANTOMBLADE_GHOST");
                    local UrsITVfNuE3Q4KNYL = (uOliCTsgFHg.getVar().get_vector(5)).tofloat() / 100.0;

                    local ipQTLPWm16I9PMrkQqZBEkVe = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/bladephantom/slash_before.ani");
                    ipQTLPWm16I9PMrkQqZBEkVe.setImageRateFromOriginal(UrsITVfNuE3Q4KNYL, UrsITVfNuE3Q4KNYL);
                    ipQTLPWm16I9PMrkQqZBEkVe.setAutoLayerWorkAnimationAddSizeRate(UrsITVfNuE3Q4KNYL);
                    local C5uuQWfCfHjX_dE54X = sq_CreatePooledObject(ipQTLPWm16I9PMrkQqZBEkVe, true);
                    C5uuQWfCfHjX_dE54X = sq_SetEnumDrawLayer(C5uuQWfCfHjX_dE54X, ENUM_DRAWLAYER_NORMAL);
                    C5uuQWfCfHjX_dE54X.setCurrentPos(sq_GetXPos(uOliCTsgFHg), sq_GetYPos(uOliCTsgFHg), sq_GetZPos(uOliCTsgFHg));
                    sq_AddObject(uOliCTsgFHg, C5uuQWfCfHjX_dE54X, OBJECTTYPE_DRAWONLY, true);
                    break;
            }
            break;
        case 241:
            if (FM75vZHloZ == 0)
                uOliCTsgFHg.resetHitObjectList();
            break;
        case 242:
            if (!uOliCTsgFHg.isMyControlObject()) break;
            if (FM75vZHloZ == 0) {
                local YI6Z3oDikhzfXDpAf = uOliCTsgFHg.getVar();
                for (local jhE4xztJZVXSvAAAi = 0; jhE4xztJZVXSvAAAi < YI6Z3oDikhzfXDpAf.get_obj_vector_size(); jhE4xztJZVXSvAAAi++) {
                    local b3Ds9mMuQUd = YI6Z3oDikhzfXDpAf.get_obj_vector(jhE4xztJZVXSvAAAi);
                    if (b3Ds9mMuQUd) {
                        local dWajiPJKlZEn7H = sq_GetCNRDObjectToActiveObject(b3Ds9mMuQUd);
                        if (dWajiPJKlZEn7H && !dWajiPJKlZEn7H.isDead())
                            sq_SendHitObjectPacket(uOliCTsgFHg, dWajiPJKlZEn7H, 0, 0, sq_GetObjectHeight(dWajiPJKlZEn7H) / 2);
                    }
                }
            } else if (FM75vZHloZ == 1) {

                uOliCTsgFHg.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
            }
            break;
        case 244:
            local VQ6Y_v3GwPlUMRkI8U = uOliCTsgFHg.getVar("subType").get_vector(0);
            if (VQ6Y_v3GwPlUMRkI8U == 1) {
                switch (FM75vZHloZ) {
                    case 0:
                        uOliCTsgFHg.resetHitObjectList();
                        break;
                    case 1:
                        local da2S1Oji7D3XNbz6pvYG = uOliCTsgFHg.getVar();
                        local BtBa4thfp4a = da2S1Oji7D3XNbz6pvYG.get_vector(0);
                        if (uOliCTsgFHg.isMyControlObject()) {
                            local Z4HK1UMwkG = uOliCTsgFHg.getXPos();
                            local iMPQ9_XYJXBJpygf = uOliCTsgFHg.getYPos();
                            sq_BinaryStartWrite();
                            sq_BinaryWriteDword(244);
                            sq_BinaryWriteDword(2);
                            sq_BinaryWriteDword(Z4HK1UMwkG);
                            sq_BinaryWriteDword(iMPQ9_XYJXBJpygf);
                            switch (BtBa4thfp4a) {
                                case 5:
                                    sq_BinaryWriteDword(3);
                                    sq_SendCreatePassiveObjectPacket(uOliCTsgFHg, 24370, 0, da2S1Oji7D3XNbz6pvYG.get_vector(1), da2S1Oji7D3XNbz6pvYG.get_vector(2), 0, uOliCTsgFHg.getDirection());
                                    break;
                                case 4:
                                    sq_BinaryWriteDword(4);
                                    sq_SendCreatePassiveObjectPacket(uOliCTsgFHg, 24370, 0, da2S1Oji7D3XNbz6pvYG.get_vector(3), da2S1Oji7D3XNbz6pvYG.get_vector(4), 0, uOliCTsgFHg.getDirection());
                                    sq_BinaryStartWrite();
                                    sq_BinaryWriteDword(244);
                                    sq_BinaryWriteDword(2);
                                    sq_BinaryWriteDword(Z4HK1UMwkG);
                                    sq_BinaryWriteDword(iMPQ9_XYJXBJpygf);
                                    sq_BinaryWriteDword(6);
                                    sq_SendCreatePassiveObjectPacket(uOliCTsgFHg, 24370, 0, da2S1Oji7D3XNbz6pvYG.get_vector(5), da2S1Oji7D3XNbz6pvYG.get_vector(6), 0, uOliCTsgFHg.getDirection());
                                    sq_BinaryStartWrite();
                                    sq_BinaryWriteDword(244);
                                    sq_BinaryWriteDword(2);
                                    sq_BinaryWriteDword(Z4HK1UMwkG);
                                    sq_BinaryWriteDword(iMPQ9_XYJXBJpygf);
                                    sq_BinaryWriteDword(0);
                                    sq_SendCreatePassiveObjectPacket(uOliCTsgFHg, 24370, 0, da2S1Oji7D3XNbz6pvYG.get_vector(7), da2S1Oji7D3XNbz6pvYG.get_vector(8), 0, uOliCTsgFHg.getDirection());
                                    break;
                                case 3:
                                    sq_BinaryWriteDword(5);
                                    sq_SendCreatePassiveObjectPacket(uOliCTsgFHg, 24370, 0, da2S1Oji7D3XNbz6pvYG.get_vector(9), da2S1Oji7D3XNbz6pvYG.get_vector(10), 0, uOliCTsgFHg.getDirection());
                                    sq_BinaryStartWrite();
                                    sq_BinaryWriteDword(244);
                                    sq_BinaryWriteDword(2);
                                    sq_BinaryWriteDword(Z4HK1UMwkG);
                                    sq_BinaryWriteDword(iMPQ9_XYJXBJpygf);
                                    sq_BinaryWriteDword(1);
                                    sq_SendCreatePassiveObjectPacket(uOliCTsgFHg, 24370, 0, da2S1Oji7D3XNbz6pvYG.get_vector(11), da2S1Oji7D3XNbz6pvYG.get_vector(12), 0, uOliCTsgFHg.getDirection());
                                    break;
                                case 2:
                                    sq_BinaryWriteDword(7);
                                    sq_SendCreatePassiveObjectPacket(uOliCTsgFHg, 24370, 0, da2S1Oji7D3XNbz6pvYG.get_vector(13), da2S1Oji7D3XNbz6pvYG.get_vector(14), 0, uOliCTsgFHg.getDirection());
                                    break;
                                case 1:
                                    sq_BinaryWriteDword(2);
                                    sq_SendCreatePassiveObjectPacket(uOliCTsgFHg, 24370, 0, da2S1Oji7D3XNbz6pvYG.get_vector(15), da2S1Oji7D3XNbz6pvYG.get_vector(16), 0, uOliCTsgFHg.getDirection());
                                    break;
                            }
                        }
                        da2S1Oji7D3XNbz6pvYG.set_vector(0, BtBa4thfp4a - 1);
                        break;
                    case 2:
                        local ykBz1CGIAHI = uOliCTsgFHg.getMyPassiveObjectCount(24370);

                        local fyckIuKMeJcQ6XKwCKeRa7S = uOliCTsgFHg.getVar().get_vector(0);
                        for (local jhE4xztJZVXSvAAAi = 0; jhE4xztJZVXSvAAAi < ykBz1CGIAHI; jhE4xztJZVXSvAAAi++) {
                            local BBXefrTufo = uOliCTsgFHg.getMyPassiveObject(24370, jhE4xztJZVXSvAAAi);
                            local SvJLlcGKTQnw3 = BBXefrTufo.getVar().get_vector(4);
                            if (SvJLlcGKTQnw3 != fyckIuKMeJcQ6XKwCKeRa7S) continue;

                            if (uOliCTsgFHg.isMyControlObject())
                                BBXefrTufo.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
                            break;
                        }
                        uOliCTsgFHg.getVar().set_vector(0, fyckIuKMeJcQ6XKwCKeRa7S + 1);
                        break;
                }
            }
            break;
        case 47:
            if (FM75vZHloZ == 0) {
                setCurrentAnimationFromCutomIndex(uOliCTsgFHg, uOliCTsgFHg.getVar().get_vector(0));
                uOliCTsgFHg.sq_SetMoveParticle("Particle/wavemark.ptl", 0.0, 0.0);
            }
            break;
    }
    return false;
}

function onChangeSkillEffect_po_qq506807329new_swordman_24370(QD7YsvQwlQkTESvRWA, _fBRu6RXz8, vqNOu_4uZ6eTnVZSgMkAs1K) {
    if (!QD7YsvQwlQkTESvRWA) return;
    switch (_fBRu6RXz8) {
        case 230:
            local am8LmPR73mquIX = vqNOu_4uZ6eTnVZSgMkAs1K.readWord();
            if (am8LmPR73mquIX == 1) {
                QD7YsvQwlQkTESvRWA.getVar().setBool(0, true);
                QD7YsvQwlQkTESvRWA.sq_RemoveMoveParticle();
                QD7YsvQwlQkTESvRWA.sq_SetMoveParticle("particle/bloodmarblemove.ptl", 0.0, -50.0);
                sq_SetSpeedToMoveParticle(QD7YsvQwlQkTESvRWA, 0, 500);
            }
            break;
        case 238:
            local EmaZCFAgOgdtC1hng = sq_GetObject(QD7YsvQwlQkTESvRWA, vqNOu_4uZ6eTnVZSgMkAs1K.readDword(), vqNOu_4uZ6eTnVZSgMkAs1K.readDword());
            if (EmaZCFAgOgdtC1hng) {
                local IvOKeO9x4Q_DE3 = sq_GetCNRDObjectToActiveObject(EmaZCFAgOgdtC1hng);
                if (IvOKeO9x4Q_DE3 && !IvOKeO9x4Q_DE3.isDead()) {
                    local mCq19BblqkxrxO5Y0 = sq_GetHeightObject(IvOKeO9x4Q_DE3) / 2;
                    if (QD7YsvQwlQkTESvRWA.isMyControlObject())
                        sq_SendHitObjectPacket(QD7YsvQwlQkTESvRWA, IvOKeO9x4Q_DE3, 0, 0, mCq19BblqkxrxO5Y0);

                    local N4gGUdRPkO9hBDoSk7tby = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/slashofhell/slashofhell_boom_dodge.ani");
                    local t3bjPcYD_VM0T_5 = sq_CreatePooledObject(N4gGUdRPkO9hBDoSk7tby, true);
                    sq_SetCurrentDirection(t3bjPcYD_VM0T_5, QD7YsvQwlQkTESvRWA.getDirection());
                    t3bjPcYD_VM0T_5.setCurrentPos(IvOKeO9x4Q_DE3.getXPos(), IvOKeO9x4Q_DE3.getYPos(), IvOKeO9x4Q_DE3.getZPos() + mCq19BblqkxrxO5Y0);
                    t3bjPcYD_VM0T_5 = sq_SetEnumDrawLayer(t3bjPcYD_VM0T_5, ENUM_DRAWLAYER_NORMAL);
                    sq_AddObject(QD7YsvQwlQkTESvRWA, t3bjPcYD_VM0T_5, OBJECTTYPE_DRAWONLY, false);
                    sq_SetMyShake(QD7YsvQwlQkTESvRWA, 10, 160);
                }
                QD7YsvQwlQkTESvRWA.getVar().remove_obj_vector(EmaZCFAgOgdtC1hng);
            }
            break;
        case 243:
            local dHgjcJpScOCPiMjzvWMa = vqNOu_4uZ6eTnVZSgMkAs1K.readDword();
            switch (dHgjcJpScOCPiMjzvWMa) {
                case 1:
                    QD7YsvQwlQkTESvRWA.stopTimeEvent(1);
                    local t3bjPcYD_VM0T_5 = (sq_getRandom(0, 100) < 50) ?
                        sq_AddDrawOnlyAniFromParent(QD7YsvQwlQkTESvRWA, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/vajra/vajra_maincloud_eff_a.ani", 0, 0, 0):
                        sq_AddDrawOnlyAniFromParent(QD7YsvQwlQkTESvRWA, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/vajra/vajra_maincloud_eff_b.ani", 0, 0, 0);
                    sq_moveWithParent(QD7YsvQwlQkTESvRWA, t3bjPcYD_VM0T_5);
                    QD7YsvQwlQkTESvRWA.getVar("atkPos").clear_vector();
                    QD7YsvQwlQkTESvRWA.getVar("atkPos").push_vector(vqNOu_4uZ6eTnVZSgMkAs1K.readDword());
                    QD7YsvQwlQkTESvRWA.getVar("atkPos").push_vector(vqNOu_4uZ6eTnVZSgMkAs1K.readDword());
                    QD7YsvQwlQkTESvRWA.setTimeEvent(2, 200, 3, true);
                    break;
            }
            break;
    }
}

function destroy_po_qq506807329new_swordman_24370(hR9ZjQq0Fe8) {
    if (!hR9ZjQq0Fe8) return;
    local rYZgA1ttCZ3La20l_yG487oC = hR9ZjQq0Fe8.getVar("skill").get_vector(0);
    switch (rYZgA1ttCZ3La20l_yG487oC) {
        case 247:
        case 243:
        case 85:
            RemoveAllAni(hR9ZjQq0Fe8);
            break;
        case 236:
            removeAllAp_swordman_flashcut(hR9ZjQq0Fe8);
            break;
        case 246:
            local jmeybLOuA7m = hR9ZjQq0Fe8.getVar("subType").get_vector(0);
            switch (jmeybLOuA7m) {
                case 1:
                    local abwkArhQongmO1nh3HV = hR9ZjQq0Fe8.getParent();
                    if (abwkArhQongmO1nh3HV) {
                        local Nojl2Mf1sWWClGF = CNSquirrelAppendage.sq_GetAppendage(abwkArhQongmO1nh3HV, "character/swordman/handlingsword/ap_handlingsword_buff.nut");
                        if (Nojl2Mf1sWWClGF) {
                            for (local URgXXdGDwRbvaoeCwrOX = 0; URgXXdGDwRbvaoeCwrOX < Nojl2Mf1sWWClGF.getVar("home").size_vector(); URgXXdGDwRbvaoeCwrOX += 4) {
                                local DhDKgtINx7X = Nojl2Mf1sWWClGF.getVar("home").get_vector(URgXXdGDwRbvaoeCwrOX);
                                if (DhDKgtINx7X == 0) {
                                    Nojl2Mf1sWWClGF.getVar("home").set_vector(URgXXdGDwRbvaoeCwrOX, Nojl2Mf1sWWClGF.getTimer().Get());
                                    Nojl2Mf1sWWClGF.getVar("home").set_vector(URgXXdGDwRbvaoeCwrOX + 1, abwkArhQongmO1nh3HV.getXPos() + 300 / ([-1, 1])[sq_getRandom(0, 1)]);
                                    Nojl2Mf1sWWClGF.getVar("home").set_vector(URgXXdGDwRbvaoeCwrOX + 2, abwkArhQongmO1nh3HV.getYPos());
                                    Nojl2Mf1sWWClGF.getVar("home").set_vector(URgXXdGDwRbvaoeCwrOX + 3, 800);
                                    return;
                                }
                            }
                            Nojl2Mf1sWWClGF.getVar("home").push_vector(Nojl2Mf1sWWClGF.getTimer().Get());
                            Nojl2Mf1sWWClGF.getVar("home").push_vector(abwkArhQongmO1nh3HV.getXPos() + 300 / ([-1, 1])[sq_getRandom(0, 1)]);
                            Nojl2Mf1sWWClGF.getVar("home").push_vector(abwkArhQongmO1nh3HV.getYPos());
                            Nojl2Mf1sWWClGF.getVar("home").push_vector(800);
                        }
                    }
                    break;
                case 2:
                    RemoveAllFlash(hR9ZjQq0Fe8);
                    break;
            }
            break;
    }
}
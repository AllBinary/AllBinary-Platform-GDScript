# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview.placement
class_name PropsTileMapPlacementVisitor
extends TileMapPlacementVisitor

const jinterfaces_PropsTileMapPlacementVisitor = " "
const jclassname_PropsTileMapPlacementVisitor = "org.allbinary.game.behavior.topview.placement.PropsTileMapPlacementVisitor"
var logUtil = null
var randomFactory = null

func jfields_PropsTileMapPlacementVisitor():
    self.logUtil = LogUtil.getInstance_0()
    self.randomFactory = MyRandomFactory.getInstance_0()
    return self

func jinit_PropsTileMapPlacementVisitor_0():
    super.jinit_TileMapPlacementVisitor_0()
    self.jfields_PropsTileMapPlacementVisitor()
    return self

func visit_2(lastMap, mapData):
    var layerIndex = 0
    var tileLayer = (lastMap.getLayer_1(layerIndex))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var mapArray = tileLayer.getMapArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(mapData)
    var size2 = J.jlen(mapData[0])
    if true:
        var index = 0
        while (index < size):
            if true:
                var index2 = 0
                while (index2 < size2):
                    if (mapArray[index][index2] == 14):
                        pass
                    else:
                        visit2_4(mapArray, mapData, index, index2)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if (J.jrem(index, 7) == 0):
                        if (mapArray[index][index2] == 19):
                            var randomInt = self.randomFactory.getAbsoluteNextIntAllowZero_1(3)
                            if JThrowable.any_pending and JThrowable.pending != null: return
                            if (randomInt == 0):
                                mapData[index][index2] = 1
                            elif (randomInt == 1):
                                mapData[index][index2] = 81
                            elif (randomInt == 2):
                                mapData[index][index2] = 97
                        elif (mapArray[index][index2] == 17):
                            var randomInt = self.randomFactory.getAbsoluteNextIntAllowZero_1(3)
                            if JThrowable.any_pending and JThrowable.pending != null: return
                            if (randomInt == 0):
                                mapData[index][index2] = 17
                            elif (randomInt == 1):
                                mapData[index][index2] = 81
                            elif (randomInt == 2):
                                mapData[index][index2] = 97
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if (J.jrem(index2, 7) == 0):
                        if (mapArray[index][index2] == 34):
                            var randomInt = self.randomFactory.getAbsoluteNextIntAllowZero_1(4)
                            if JThrowable.any_pending and JThrowable.pending != null: return
                            if (randomInt == 0):
                                mapData[index][index2] = 33
                            elif (randomInt == 1):
                                mapData[index][index2] = 65
                            elif (randomInt == 2):
                                mapData[index][index2] = 81
                            elif (randomInt == 3):
                                mapData[index][index2] = 97
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func visit2_4(mapArray, mapData, index, index2):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var countX = 0
    var countY = 0
    var index3 = (((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if true:
        var index4 = (((int(index2 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index4 > 0):
            index3 = J.jint(index3 - 1)
            if ((index3 < 0) or (index4 < 0)):
                return
            if ((mapArray[index3][index4] != 14) or (mapData[index3][index4] != 0)):
                if ((countX > 10) and (countY > 10)):
                    if true:
                        var index5 = (((int(index3 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        while (index5 < (((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                            if true:
                                var index6 = (((int(index4 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                                while (index6 < (((int(index2 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                                    if ((mapArray[index5][index6] != 14) or (mapData[index5][index6] != 0)):
                                        return
                                    index6 = J.jint(index6 + 1)
                            index5 = J.jint(index5 + 1)
                    var x = (((int(index - (J.jdiv(countX, 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var y = (((int(index2 - (J.jdiv(countY, 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if ((((x >= 0) and (y >= 0)) and (x < J.jlen(mapData))) and (y < J.jlen(mapData[0]))):
                        pass
                return
            countY = J.jint(countY + 1)
            countX = J.jint(countX + 1)
            index4 = J.jint(index4 - 1)


# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview.placement
class_name AllAnimationsEverywhereTileMapPlacementVisitor
extends TileMapPlacementVisitor

const jinterfaces_AllAnimationsEverywhereTileMapPlacementVisitor = " "
const jclassname_AllAnimationsEverywhereTileMapPlacementVisitor = "org.allbinary.game.behavior.topview.placement.AllAnimationsEverywhereTileMapPlacementVisitor"

func jfields_AllAnimationsEverywhereTileMapPlacementVisitor():
    return self

func jinit_AllAnimationsEverywhereTileMapPlacementVisitor_0():
    super.jinit_TileMapPlacementVisitor_0()
    self.jfields_AllAnimationsEverywhereTileMapPlacementVisitor()
    return self

func visit_2(lastMap, mapData):
    var size = J.jlen(mapData)
    var size2 = (((int(J.jlen(mapData[0]) - 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if true:
        var index = 0
        while (index < size):
            if true:
                var index2 = 0
                while (index2 < size2):
                    mapData[index][index2] = 1
                    mapData[index][(((int(index2 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = 17
                    mapData[index][(((int(index2 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = 33
                    mapData[index][(((int(index2 + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = 49
                    mapData[index][(((int(index2 + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = 65
                    mapData[index][(((int(index2 + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = 81
                    mapData[index][(((int(index2 + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = 97
                    index2 = (((int(index2 + 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            index = J.jint(index + 1)


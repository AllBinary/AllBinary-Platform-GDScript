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
    var size2 = J.jint(J.jlen(mapData[0]) - 7)
    if true:
        var index = 0
        while (index < size):
            if true:
                var index2 = 0
                while (index2 < size2):
                    mapData[index][index2] = 1
                    mapData[index][J.jint(index2 + 1)] = 17
                    mapData[index][J.jint(index2 + 2)] = 33
                    mapData[index][J.jint(index2 + 3)] = 49
                    mapData[index][J.jint(index2 + 4)] = 65
                    mapData[index][J.jint(index2 + 5)] = 81
                    mapData[index][J.jint(index2 + 6)] = 97
                    index2 = J.jint(index2 + 7)
            index = J.jint(index + 1)


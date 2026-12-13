# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
class_name TopViewCharacterBehavior
extends JObject

const jinterfaces_TopViewCharacterBehavior = " "
const jclassname_TopViewCharacterBehavior = "org.allbinary.game.behavior.topview.TopViewCharacterBehavior"

func jfields_TopViewCharacterBehavior():
    return self

func jinit_TopViewCharacterBehavior_0():
    super.jinit_JObject_0()
    self.jfields_TopViewCharacterBehavior()
    return self

func terrainEvent_6(layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition):
    pass

func terrainMove_4(layer, geographicMapInterfaceArray, x, y):
    pass

func hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray):
    var size = J.jlen(geographicMapInterfaceArray)
    var basicTopViewGeographicMapCellTypeFactory = null
    if true:
        var index = 0
        while (index < size):
            basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType_1(geographicMapCellTypeArray[index]):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false


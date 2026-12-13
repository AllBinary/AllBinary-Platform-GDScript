# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
class_name NonPlayerTopViewCharacterBehavior
extends TopViewCharacterBehavior

const jinterfaces_NonPlayerTopViewCharacterBehavior = " "
const jclassname_NonPlayerTopViewCharacterBehavior = "org.allbinary.game.behavior.topview.NonPlayerTopViewCharacterBehavior"
var geographicMapBehavior = null
var CLIFF = null

func jfields_NonPlayerTopViewCharacterBehavior():
    self.geographicMapBehavior = MultiGeographicMapBehavior.new().jinit_MultiGeographicMapBehavior_0()
    self.CLIFF = BasicTerrainInfo.new().jinit_BasicTerrainInfo_1(AngleFactory.getInstance_0().DOWN)
    return self

func jinit_NonPlayerTopViewCharacterBehavior_0():
    super.jinit_TopViewCharacterBehavior_0()
    self.jfields_NonPlayerTopViewCharacterBehavior()
    return self

func terrainEvent_7(layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition):
    var maxColumns = geographicMapInterfaceArray[0].getAllBinaryTiledLayer_0().getColumns_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((geographicMapCellPosition.getColumn_0() > 0) and (geographicMapCellPosition.getColumn_0() < maxColumns)):
        var nextTerrainGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        var geographicMapCellPositionFactory = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(direction, DirectionFactory.getInstance_0().LEFT):
            nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2((geographicMapCellPosition.getColumn_0() - 1), geographicMapCellPosition.getRow_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        elif J.jsame(direction, DirectionFactory.getInstance_0().RIGHT):
            nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2((geographicMapCellPosition.getColumn_0() + 1), geographicMapCellPosition.getRow_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var hasSolidBlock = hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not hasSolidBlock):
            var terrainEvent = TerrainEventCircularStaticPool.getInstance_0().getNext_1(self.CLIFF)
            if JThrowable.any_pending and JThrowable.pending != null: return
            TerrainEventHandler.getInstance_1(layer).fireEvent_1(terrainEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func terrainMove_4(layer, geographicMapInterfaceArray, x, y):
    layer.moveDXY_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return


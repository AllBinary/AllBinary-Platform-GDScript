# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
class_name GeographicMapTopViewGameLayerBehavior1
extends GeographicMapTopViewLayerBehavior

const jinterfaces_GeographicMapTopViewGameLayerBehavior1 = " "
const jclassname_GeographicMapTopViewGameLayerBehavior1 = "org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior1"
var logUtil = null
var gravityUtil = null
var geographicMapBehavior = null
var autoStepBlocks = false
var offsetY = 0
var previousGeographicMapCellPosition = null

func jfields_GeographicMapTopViewGameLayerBehavior1():
    self.logUtil = LogUtil.getInstance_0()
    self.gravityUtil = GravityUtil.getInstance_0()
    self.geographicMapBehavior = MultiGeographicMapBehavior.new().jinit_MultiGeographicMapBehavior_0()
    self.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    return self

func jinit_GeographicMapTopViewGameLayerBehavior1_3(maxGravityActionIndex, autoStepBlocks, offsetY):
    super.jinit_GeographicMapTopViewLayerBehavior_1(maxGravityActionIndex)
    self.jfields_GeographicMapTopViewGameLayerBehavior1()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.autoStepBlocks = autoStepBlocks
    self.offsetY = offsetY
    return self

func gravity_4(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition):
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION):
        self.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var hasSolidBlock = hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not hasSolidBlock):
            self.gravityUtil.process_2(velocityProperties, self.gravityUtil.GAME_GRAVITY_VELOCITY)
            if JThrowable.any_pending and JThrowable.pending != null: return
            velocityProperties.limitXYToForwardAndReverseMaxVelocity_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gravity_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPosition_4(geographicMapInterfaceArray, layer, x, y):
    var xCellPosition = (((int((((int(layer.getXP_0() + (((int(-x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + layer.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yCellPosition = (((int((((int(layer.getYP_0() + (((int(-y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + layer.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition)

func getLeftPosition_2(geographicMapInterfaceArray, layer):
    var xCellPosition = layer.getXP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yCellPosition = (((int(layer.getYP_0() + layer.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition)

func getRightPosition_2(geographicMapInterfaceArray, layer):
    var xCellPosition = (((int(layer.getXP_0() + layer.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yCellPosition = (((int(layer.getYP_0() + layer.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition)

func getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y):
    var geographicMapCellPosition = getPosition_4(geographicMapInterfaceArray, layer, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not J.jsame(self.previousGeographicMapCellPosition, geographicMapCellPosition) and not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
        var possibleStepGeographicMapCellPosition = geographicMapCellPosition
        var tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if ((((possibleStepGeographicMapCellPosition.getColumn_0() > 0) and (possibleStepGeographicMapCellPosition.getRow_0() > 0)) and (possibleStepGeographicMapCellPosition.getColumn_0() < tiledLayer.getColumns_0())) and (possibleStepGeographicMapCellPosition.getRow_0() < tiledLayer.getRows_0())):
            self.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var hasSolidBlock = hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if hasSolidBlock:
                velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
            else:
                self.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition
                return possibleStepGeographicMapCellPosition
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

func moveAndLand_7(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y):
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION):
        var topViewCharacterInterface = (layer)
        topViewCharacterInterface.terrainMove_4(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func move_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y):
    var geographicMapCellPosition = getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    moveAndLand_7(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION):
        return false
    else:
        return true

func left_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer):
    var geographicMapCellPosition = getLeftPosition_2(geographicMapInterfaceArray, layer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION):
        var possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2(geographicMapCellPosition.getColumn_0(), (geographicMapCellPosition.getRow_0() - 1))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var hasSolidBlock = hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if hasSolidBlock:
            if self.autoStepBlocks:
                var topViewCharacterInterface = (layer)
                topViewCharacterInterface.leftp_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            var topViewCharacterInterface = (layer)
            topViewCharacterInterface.leftp_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func right_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer):
    var geographicMapCellPosition = getRightPosition_2(geographicMapInterfaceArray, layer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION):
        var possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2(geographicMapCellPosition.getColumn_0(), (geographicMapCellPosition.getRow_0() - 1))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var hasSolidBlock = hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if hasSolidBlock:
            if self.autoStepBlocks:
                var topViewCharacterInterface = (layer)
                topViewCharacterInterface.rightp_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            var topViewCharacterInterface = (layer)
            topViewCharacterInterface.rightp_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return


# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop
class_name RaceTrackAdjacentDropCellPositionGenerator
extends RaceTrackDropCellPositionGenerator

const jinterfaces_RaceTrackAdjacentDropCellPositionGenerator = " "
const jclassname_RaceTrackAdjacentDropCellPositionGenerator = "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropCellPositionGenerator"
var layerCoveringCellPositionsUtil = null
var groupCommonFactory = null
var surroundingCellPositions = null
var hashtable = null
var geographicMapDirectionUtil = null
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_RaceTrackAdjacentDropCellPositionGenerator()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_RaceTrackAdjacentDropCellPositionGenerator()
    SINGLETON = value
    return value

static var jclinitstate_RaceTrackAdjacentDropCellPositionGenerator = false
static func jclinit_RaceTrackAdjacentDropCellPositionGenerator():
    if jclinitstate_RaceTrackAdjacentDropCellPositionGenerator:
        return
    jclinitstate_RaceTrackAdjacentDropCellPositionGenerator = true
    SINGLETON = RaceTrackAdjacentDropCellPositionGenerator.new().jinit_RaceTrackAdjacentDropCellPositionGenerator_0()

func jfields_RaceTrackAdjacentDropCellPositionGenerator():
    self.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance_0()
    self.groupCommonFactory = GroupCommonFactory.getInstance_0()
    self.surroundingCellPositions = J.jnewarray(4, null)
    self.hashtable = StdUtil.getInstance_0().createHashtable_0()
    self.geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_RaceTrackAdjacentDropCellPositionGenerator()
    return RaceTrackAdjacentDropCellPositionGenerator.SINGLETON

func jinit_RaceTrackAdjacentDropCellPositionGenerator_0():
    jclinit_RaceTrackAdjacentDropCellPositionGenerator()
    super.jinit_RaceTrackDropCellPositionGenerator_0()
    self.jfields_RaceTrackAdjacentDropCellPositionGenerator()
    pass
    return self

func getFirstNonRoadAdjacentCellPosition_2(column, row):
    var nonRoadGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    var geographicMapCellPositionFactory = self.raceTrackGeographicMap.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.surroundingCellPositions[0] = geographicMapCellPositionFactory.getAt_2(column, (((int(row - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.surroundingCellPositions[1] = geographicMapCellPositionFactory.getAt_2(column, (((int(row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.surroundingCellPositions[2] = geographicMapCellPositionFactory.getAt_2((((int(column - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), row)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.surroundingCellPositions[3] = geographicMapCellPositionFactory.getAt_2((((int(column + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), row)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var baseRaceTrackGeographicMap = self.raceTrackGeographicMap
    var raceTrackGeographicMapCellTypeFactory = baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapCellPosition = null
    var raceTrackGeographicMapCellType = null
    if true:
        var index = J.jlen(self.surroundingCellPositions)
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp1 = index
            if not ((jtemp1 >= 0)): break
            geographicMapCellPosition = self.surroundingCellPositions[index]
            raceTrackGeographicMapCellType = self.raceTrackGeographicMap.getCellTypeAt_1(geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (not raceTrackGeographicMapCellTypeFactory.isPath_1(raceTrackGeographicMapCellType)):
                nonRoadGeographicMapCellPosition = geographicMapCellPosition
                break
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return nonRoadGeographicMapCellPosition

func update_2(allBinaryGameLayerManager, geographicMapInterface):
    self.hashtable.put_2(AllBinaryGameLayerManager.jget_ID(), allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.update_2(allBinaryGameLayerManager, geographicMapInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func drop_2(allBinaryLayerManager, index):
    var geographicMapCellPosition = self.list.get_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var randomGeographicMapCellPosition = getFirstNonRoadAdjacentCellPosition_2(geographicMapCellPosition.getColumn_0(), geographicMapCellPosition.getRow_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (randomGeographicMapCellPosition == null):
        return
    var dropCellPositionHistory = DropCellPositionHistory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not dropCellPositionHistory.isCellPositionWithDrop_1(geographicMapCellPosition)):
        var direction = self.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition_2(randomGeographicMapCellPosition, geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var objectCanBeNull = self.hashtable.get_1(self.groupCommonFactory.ID)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (objectCanBeNull != null):
            pass
        else:
            self.hashtable.put_2(self.groupCommonFactory.ID, BasicGroupFactory.getInstance_0().NONE_ARRAY)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.hashtable.put_2(DirectionFactory.getInstance_0().NAME, direction)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var point = randomGeographicMapCellPosition.getPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var x = point.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var y = point.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var z = point.getZ_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var layerInterface = RaceTrackAdjacentDropLayerFactory.getInstance_0().getRandomInstance_0().getNextInstance_4(self.hashtable, x, y, z)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var baseRaceTrackGeographicMap = self.raceTrackGeographicMap
        var list = self.layerCoveringCellPositionsUtil.getAll_4(baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, BasicArrayListD.new().jinit_BasicArrayListD_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        if dropCellPositionHistory.anyCellPositionWithDrop_1(list):
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var geographicMapCellType = null
        if true:
            var index2 = list.size_0()
            var jfor1 = true
            while true:
                if jfor1:
                    jfor1 = false
                else:
                    pass
                index2 = J.jint(index2 - 1)
                var jtemp7 = index2
                if not ((jtemp7 >= 0)): break
                geographicMapCellType = self.raceTrackGeographicMap.getCellTypeAt_1(list.get_1(index2))
                if JThrowable.any_pending and JThrowable.pending != null: return
                if self.raceTrackGeographicMapCellTypeFactory.isPath_1(geographicMapCellType):
                    return
                if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        dropCellPositionHistory.addAll_2(list, layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        allBinaryLayerManager.append_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return


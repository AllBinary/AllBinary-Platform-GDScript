# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop
class_name RaceTrackRandomDropCellPositionGenerator
extends RaceTrackDropCellPositionGenerator

const jinterfaces_RaceTrackRandomDropCellPositionGenerator = " "
const jclassname_RaceTrackRandomDropCellPositionGenerator = "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackRandomDropCellPositionGenerator"
var myRandomFactory_pRaceTrackRandomDropCellPositionGenerator = null
var cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator = 3
var totalCells_pRaceTrackRandomDropCellPositionGenerator = 0
var rowArray_pRaceTrackRandomDropCellPositionGenerator = null
var columnArray_pRaceTrackRandomDropCellPositionGenerator = null
var cellWidth_pRaceTrackRandomDropCellPositionGenerator = 0
var cellHeight_pRaceTrackRandomDropCellPositionGenerator = 0
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_RaceTrackRandomDropCellPositionGenerator()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_RaceTrackRandomDropCellPositionGenerator()
    SINGLETON = value
    return value

static var jclinitstate_RaceTrackRandomDropCellPositionGenerator = false
static func jclinit_RaceTrackRandomDropCellPositionGenerator():
    if jclinitstate_RaceTrackRandomDropCellPositionGenerator:
        return
    jclinitstate_RaceTrackRandomDropCellPositionGenerator = true
    SINGLETON = RaceTrackRandomDropCellPositionGenerator.new().jinit_RaceTrackRandomDropCellPositionGenerator_0()

func jfields_RaceTrackRandomDropCellPositionGenerator():
    self.myRandomFactory_pRaceTrackRandomDropCellPositionGenerator = MyRandomFactory.getInstance_0()
    self.totalCells_pRaceTrackRandomDropCellPositionGenerator = (((int(self.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator * self.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.rowArray_pRaceTrackRandomDropCellPositionGenerator = [0, 1, 2, 0, 1, 2, 0, 1, 2]
    self.columnArray_pRaceTrackRandomDropCellPositionGenerator = [0, 0, 0, 1, 1, 1, 2, 2, 2]
    return self

static func getInstance_0():
    jclinit_RaceTrackRandomDropCellPositionGenerator()
    return RaceTrackRandomDropCellPositionGenerator.SINGLETON

func jinit_RaceTrackRandomDropCellPositionGenerator_0():
    jclinit_RaceTrackRandomDropCellPositionGenerator()
    super.jinit_RaceTrackDropCellPositionGenerator_0()
    self.jfields_RaceTrackRandomDropCellPositionGenerator()
    pass
    return self

func update_2(allBinaryGameLayerManager, geographicMapInterface):
    super.update_2(allBinaryGameLayerManager, geographicMapInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellWidth_pRaceTrackRandomDropCellPositionGenerator = J.jdiv(tiledLayer.getCellWidth_0(), self.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellHeight_pRaceTrackRandomDropCellPositionGenerator = J.jdiv(tiledLayer.getCellHeight_0(), self.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator)
    if JThrowable.any_pending and JThrowable.pending != null: return

func drop_2(allBinaryLayerManager, index):
    var geographicMapCellPosition = self.list.get_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var point = geographicMapCellPosition.getPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var randomCell = self.myRandomFactory_pRaceTrackRandomDropCellPositionGenerator.getAbsoluteNextInt_1(self.totalCells_pRaceTrackRandomDropCellPositionGenerator)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var row = self.rowArray_pRaceTrackRandomDropCellPositionGenerator[randomCell]
    var column = self.columnArray_pRaceTrackRandomDropCellPositionGenerator[randomCell]
    var x = (((int(point.getX_0() + ((((int(row * self.cellWidth_pRaceTrackRandomDropCellPositionGenerator) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y = (((int(point.getY_0() + ((((int(column * self.cellHeight_pRaceTrackRandomDropCellPositionGenerator) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var pickedUpLayerInterfaceFactory = DropLayerFactory.getInstance_0().getRandomInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayer = self.raceTrackGeographicMap.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var pickupLayer = PickupLayerCircularStaticPool.getInstance_0().getInstanceXYZ_4(pickedUpLayerInterfaceFactory, x, y, (((int(tiledLayer.getZP_0() + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    pickupLayer.setTiledLayer_1(tiledLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    allBinaryLayerManager.append_1(pickupLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return


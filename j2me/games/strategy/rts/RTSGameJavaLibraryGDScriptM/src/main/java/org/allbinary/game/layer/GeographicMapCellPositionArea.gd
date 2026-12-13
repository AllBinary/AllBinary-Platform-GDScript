# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GeographicMapCellPositionArea
extends GeographicMapCellPositionAreaBase

const jinterfaces_GeographicMapCellPositionArea = " "
const jclassname_GeographicMapCellPositionArea = "org.allbinary.game.layer.GeographicMapCellPositionArea"
var cellPositionsUtil = null
var layerCoveringCellPositionsUtil = null
var reusableOccupyingGeographicMapCellPositionList = null
var reusableSurroundingGeographicMapCellPositionList = null
var surroundingCircularIndexUtil = null
var layerInterface = null
var LIST = null
var occupyingGeographicMapCellPositionList = null
var surroundingGeographicMapCellPositionList = null

func jfields_GeographicMapCellPositionArea():
    self.cellPositionsUtil = CellPositionsUtil.getInstance_0()
    self.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance_0()
    self.reusableOccupyingGeographicMapCellPositionList = BasicArrayListS.new().jinit_BasicArrayListS_1(4)
    self.reusableSurroundingGeographicMapCellPositionList = BasicArrayListS.new().jinit_BasicArrayListS_1(12)
    self.surroundingCircularIndexUtil = CircularIndexUtil.createInstance_1(0)
    self.LIST = BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    self.occupyingGeographicMapCellPositionList = self.LIST
    self.surroundingGeographicMapCellPositionList = self.LIST
    return self

func jinit_GeographicMapCellPositionArea_1(layerInterface):
    super.jinit_GeographicMapCellPositionAreaBase_0()
    self.jfields_GeographicMapCellPositionArea()
    self.layerInterface = layerInterface
    return self

func update_1(geographicMapInterface):
    self.occupyingGeographicMapCellPositionList = self.layerCoveringCellPositionsUtil.getAllXY_5(geographicMapInterface, self.layerInterface, self.layerInterface.getXP_0(), self.layerInterface.getYP_0(), self.reusableOccupyingGeographicMapCellPositionList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.surroundingGeographicMapCellPositionList = self.cellPositionsUtil.getAllSurrounding_3(geographicMapInterface, self.occupyingGeographicMapCellPositionList, self.reusableSurroundingGeographicMapCellPositionList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.surroundingCircularIndexUtil.setSize_1(self.surroundingGeographicMapCellPositionList.size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getOccupyingGeographicMapCellPositionList_0():
    return self.occupyingGeographicMapCellPositionList

func getSurroundingGeographicMapCellPositionList_0():
    return self.surroundingGeographicMapCellPositionList

func getNextSurroundingGeographicMapCellPosition_0():
    var geographicMapCellPosition = self.surroundingGeographicMapCellPositionList.get_1(self.surroundingCircularIndexUtil.getIndex_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.surroundingCircularIndexUtil.next_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapCellPosition


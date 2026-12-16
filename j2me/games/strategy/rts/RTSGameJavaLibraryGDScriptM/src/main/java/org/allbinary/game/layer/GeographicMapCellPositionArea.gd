# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GeographicMapCellPositionArea
extends GeographicMapCellPositionAreaBase

const jinterfaces_GeographicMapCellPositionArea = " "
const jclassname_GeographicMapCellPositionArea = "org.allbinary.game.layer.GeographicMapCellPositionArea"
var cellPositionsUtil_pGeographicMapCellPositionArea = null
var layerCoveringCellPositionsUtil_pGeographicMapCellPositionArea = null
var reusableOccupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea = null
var reusableSurroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea = null
var surroundingCircularIndexUtil_pGeographicMapCellPositionArea = null
var layerInterface_pGeographicMapCellPositionArea = null
var LIST_pGeographicMapCellPositionArea = null
var occupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea = null
var surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea = null

func jfields_GeographicMapCellPositionArea():
    self.cellPositionsUtil_pGeographicMapCellPositionArea = CellPositionsUtil.getInstance_0()
    self.layerCoveringCellPositionsUtil_pGeographicMapCellPositionArea = LayerCoveringCellPositionsUtil.getInstance_0()
    self.reusableOccupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea = BasicArrayListS.new().jinit_BasicArrayListS_1(4)
    self.reusableSurroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea = BasicArrayListS.new().jinit_BasicArrayListS_1(12)
    self.surroundingCircularIndexUtil_pGeographicMapCellPositionArea = CircularIndexUtil.createInstance_1(0)
    self.LIST_pGeographicMapCellPositionArea = BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    self.occupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea = self.LIST_pGeographicMapCellPositionArea
    self.surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea = self.LIST_pGeographicMapCellPositionArea
    return self

func jinit_GeographicMapCellPositionArea_1(layerInterface):
    super.jinit_GeographicMapCellPositionAreaBase_0()
    self.jfields_GeographicMapCellPositionArea()
    self.layerInterface_pGeographicMapCellPositionArea = layerInterface
    return self

func update_1(geographicMapInterface):
    self.occupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea = self.layerCoveringCellPositionsUtil_pGeographicMapCellPositionArea.getAllXY_5(geographicMapInterface, self.layerInterface_pGeographicMapCellPositionArea, self.layerInterface_pGeographicMapCellPositionArea.getXP_0(), self.layerInterface_pGeographicMapCellPositionArea.getYP_0(), self.reusableOccupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea = self.cellPositionsUtil_pGeographicMapCellPositionArea.getAllSurrounding_3(geographicMapInterface, self.occupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea, self.reusableSurroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.surroundingCircularIndexUtil_pGeographicMapCellPositionArea.setSize_1(self.surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea.size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getOccupyingGeographicMapCellPositionList_0():
    return self.occupyingGeographicMapCellPositionList_pGeographicMapCellPositionArea

func getSurroundingGeographicMapCellPositionList_0():
    return self.surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea

func getNextSurroundingGeographicMapCellPosition_0():
    var geographicMapCellPosition = self.surroundingGeographicMapCellPositionList_pGeographicMapCellPositionArea.get_1(self.surroundingCircularIndexUtil_pGeographicMapCellPositionArea.getIndex_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.surroundingCircularIndexUtil_pGeographicMapCellPositionArea.next_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapCellPosition


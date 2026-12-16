# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map
class_name LayerCoveringCellPositionsUtil
extends JObject

const jinterfaces_LayerCoveringCellPositionsUtil = " "
const jclassname_LayerCoveringCellPositionsUtil = "org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil"
var cellPositionsUtil_pLayerCoveringCellPositionsUtil = null
static var instance = null
static func jget_instance():
    jclinit_LayerCoveringCellPositionsUtil()
    return instance
static func jset_instance(value):
    jclinit_LayerCoveringCellPositionsUtil()
    instance = value
    return value

static var jclinitstate_LayerCoveringCellPositionsUtil = false
static func jclinit_LayerCoveringCellPositionsUtil():
    if jclinitstate_LayerCoveringCellPositionsUtil:
        return
    jclinitstate_LayerCoveringCellPositionsUtil = true
    instance = LayerCoveringCellPositionsUtil.new().jinit_LayerCoveringCellPositionsUtil_0()

func jfields_LayerCoveringCellPositionsUtil():
    self.cellPositionsUtil_pLayerCoveringCellPositionsUtil = CellPositionsUtil.getInstance_0()
    return self

func jinit_LayerCoveringCellPositionsUtil_0():
    jclinit_LayerCoveringCellPositionsUtil()
    super.jinit_JObject_0()
    self.jfields_LayerCoveringCellPositionsUtil()
    return self

static func getInstance_0():
    jclinit_LayerCoveringCellPositionsUtil()
    return LayerCoveringCellPositionsUtil.instance

func getAllXY_5(geographicMapInterface, layerInterface, x, y, reusableList):
    var topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return getAll_4(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList)

func getAll_4(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList):
    reusableList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var columns = J.jdiv(layerInterface.getWidth_0(), geographicMapInterface.getAllBinaryTiledLayer_0().getCellWidth_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rows = J.jdiv(layerInterface.getHeight_0(), geographicMapInterface.getAllBinaryTiledLayer_0().getCellHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (columns == 0):
        columns = 1
    if (rows == 0):
        rows = 1
    return self.cellPositionsUtil_pLayerCoveringCellPositionsUtil.getAll_5(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList)


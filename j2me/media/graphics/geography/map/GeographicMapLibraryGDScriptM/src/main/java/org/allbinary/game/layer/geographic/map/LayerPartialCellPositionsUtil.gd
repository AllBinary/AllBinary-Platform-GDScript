# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map
class_name LayerPartialCellPositionsUtil
extends JObject

const jinterfaces_LayerPartialCellPositionsUtil = " "
const jclassname_LayerPartialCellPositionsUtil = "org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil"
static var instance = null
static func jget_instance():
    jclinit_LayerPartialCellPositionsUtil()
    return instance
static func jset_instance(value):
    jclinit_LayerPartialCellPositionsUtil()
    instance = value
    return value

static var jclinitstate_LayerPartialCellPositionsUtil = false
static func jclinit_LayerPartialCellPositionsUtil():
    if jclinitstate_LayerPartialCellPositionsUtil:
        return
    jclinitstate_LayerPartialCellPositionsUtil = true
    instance = LayerPartialCellPositionsUtil.new().jinit_LayerPartialCellPositionsUtil_0()

func jfields_LayerPartialCellPositionsUtil():
    return self

func jinit_LayerPartialCellPositionsUtil_0():
    jclinit_LayerPartialCellPositionsUtil()
    super.jinit_JObject_0()
    self.jfields_LayerPartialCellPositionsUtil()
    return self

func getAll_3(geographicMapInterface, layerInterface, reusableList):
    reusableList.clear_0()
    if JThrowable.pending != null: return J.jnil()
    var topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(layerInterface.getXP_0(), layerInterface.getYP_0())
    if JThrowable.pending != null: return J.jnil()
    var topRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(J.jint(layerInterface.getXP_0() + layerInterface.getWidth_0()), layerInterface.getYP_0())
    if JThrowable.pending != null: return J.jnil()
    var bottomLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(layerInterface.getXP_0(), J.jint(layerInterface.getYP_0() + layerInterface.getHeight_0()))
    if JThrowable.pending != null: return J.jnil()
    var bottomRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(J.jint(layerInterface.getXP_0() + layerInterface.getWidth_0()), J.jint(layerInterface.getYP_0() + layerInterface.getHeight_0()))
    if JThrowable.pending != null: return J.jnil()
    if not J.jsame(topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        reusableList.add_1(topLeftGeographicMapCellPosition)
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    if (not J.jsame(topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) and not J.jsame(topLeftGeographicMapCellPosition, topRightGeographicMapCellPosition)):
        reusableList.add_1(topRightGeographicMapCellPosition)
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    if (not J.jsame(bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) and (not reusableList.contains_1(bottomLeftGeographicMapCellPosition))):
        reusableList.add_1(bottomLeftGeographicMapCellPosition)
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    if (not J.jsame(bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) and (not reusableList.contains_1(bottomRightGeographicMapCellPosition))):
        reusableList.add_1(bottomRightGeographicMapCellPosition)
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    return reusableList

func getAllDXY_5(geographicMapInterface, layerInterface, dx, dy, reusableList):
    reusableList.clear_0()
    if JThrowable.pending != null: return J.jnil()
    var topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(J.jint(layerInterface.getXP_0() + dx), J.jint(layerInterface.getYP_0() + dy))
    if JThrowable.pending != null: return J.jnil()
    var topRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(J.jint(J.jint(layerInterface.getXP_0() + layerInterface.getWidth_0()) + dx), J.jint(layerInterface.getYP_0() + dy))
    if JThrowable.pending != null: return J.jnil()
    var bottomLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(J.jint(layerInterface.getXP_0() + dx), J.jint(J.jint(layerInterface.getYP_0() + layerInterface.getHeight_0()) + dy))
    if JThrowable.pending != null: return J.jnil()
    var bottomRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(J.jint(J.jint(layerInterface.getXP_0() + layerInterface.getWidth_0()) + dx), J.jint(J.jint(layerInterface.getYP_0() + layerInterface.getHeight_0()) + dy))
    if JThrowable.pending != null: return J.jnil()
    if not J.jsame(topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        reusableList.add_1(topLeftGeographicMapCellPosition)
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    if (not J.jsame(topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) and not J.jsame(topLeftGeographicMapCellPosition, topRightGeographicMapCellPosition)):
        reusableList.add_1(topRightGeographicMapCellPosition)
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    if (not J.jsame(bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) and (not reusableList.contains_1(bottomLeftGeographicMapCellPosition))):
        reusableList.add_1(bottomLeftGeographicMapCellPosition)
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    if (not J.jsame(bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) and (not reusableList.contains_1(bottomRightGeographicMapCellPosition))):
        reusableList.add_1(bottomRightGeographicMapCellPosition)
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    return reusableList

static func getInstance_0():
    jclinit_LayerPartialCellPositionsUtil()
    return LayerPartialCellPositionsUtil.instance


# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name CellPositionsUtil
extends JObject

const jinterfaces_CellPositionsUtil = " "
const jclassname_CellPositionsUtil = "org.allbinary.media.graphics.geography.map.CellPositionsUtil"
var reusableSingleThreadedSurroundingList = null
var surroundArray = null
static var instance = null
static func jget_instance():
    jclinit_CellPositionsUtil()
    return instance
static func jset_instance(value):
    jclinit_CellPositionsUtil()
    instance = value
    return value

static var jclinitstate_CellPositionsUtil = false
static func jclinit_CellPositionsUtil():
    if jclinitstate_CellPositionsUtil:
        return
    jclinitstate_CellPositionsUtil = true
    instance = CellPositionsUtil.new().jinit_CellPositionsUtil_0()

func jfields_CellPositionsUtil():
    self.reusableSingleThreadedSurroundingList = BasicArrayListS.new().jinit_BasicArrayListS_1(8)
    self.surroundArray = [[J.jint(-1), J.jint(-1)], [0, J.jint(-1)], [1, J.jint(-1)], [J.jint(-1), 1], [0, 1], [1, 1], [1, 0], [J.jint(-1), 0]]
    return self

func jinit_CellPositionsUtil_0():
    jclinit_CellPositionsUtil()
    super.jinit_JObject_0()
    self.jfields_CellPositionsUtil()
    return self

static func getInstance_0():
    jclinit_CellPositionsUtil()
    return CellPositionsUtil.instance

func getAll_5(geographicMapInterface, topRightGeographicMapCellPosition, columns, rows, reusableList):
    reusableList.clear_0()
    if JThrowable.pending != null: return J.jnil()
    var geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.pending != null: return J.jnil()
    var lastColumn = J.jint(topRightGeographicMapCellPosition.getColumn_0() + columns)
    if JThrowable.pending != null: return J.jnil()
    var lastRow = J.jint(topRightGeographicMapCellPosition.getRow_0() + rows)
    if JThrowable.pending != null: return J.jnil()
    if ((((columns > 1) and (lastColumn > geographicMapInterface.getAllBinaryTiledLayer_0().getColumns_0()))) or (((rows > 1) and (lastRow > geographicMapInterface.getAllBinaryTiledLayer_0().getRows_0())))):
        return reusableList
    if JThrowable.pending != null: return J.jnil()
    if true:
        var rowIndex = 0
        while (rowIndex < rows):
            if true:
                var columnIndex = 0
                while (columnIndex < columns):
                    var geographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(J.jint(topRightGeographicMapCellPosition.getColumn_0() + columnIndex), J.jint(topRightGeographicMapCellPosition.getRow_0() + rowIndex))
                    if JThrowable.pending != null: return J.jnil()
                    reusableList.add_1(geographicMapCellPosition)
                    if JThrowable.pending != null: return J.jnil()
                    columnIndex = J.jint(columnIndex + 1)
            if JThrowable.pending != null: return J.jnil()
            rowIndex = J.jint(rowIndex + 1)
    if JThrowable.pending != null: return J.jnil()
    return reusableList

func getAllSurrounding_3(geographicMapInterface, occupyList, reusableList):
    reusableList.clear_0()
    if JThrowable.pending != null: return J.jnil()
    if true:
        var index = J.jint(occupyList.size_0() - 1)
        while (index >= 0):
            var layerGeographicMapCellPosition = occupyList.get_1(index)
            if JThrowable.pending != null: return J.jnil()
            var surroundingGeographicMapCellPositionList = getAllSurroundingAt_3(geographicMapInterface, layerGeographicMapCellPosition, self.reusableSingleThreadedSurroundingList)
            if JThrowable.pending != null: return J.jnil()
            if true:
                var index2 = J.jint(surroundingGeographicMapCellPositionList.size_0() - 1)
                while (index2 >= 0):
                    var geographicMapCellPosition = surroundingGeographicMapCellPositionList.get_1(index2)
                    if JThrowable.pending != null: return J.jnil()
                    if ((not reusableList.contains_1(geographicMapCellPosition)) and (not occupyList.contains_1(geographicMapCellPosition))):
                        reusableList.add_1(geographicMapCellPosition)
                        if JThrowable.pending != null: return J.jnil()
                    if JThrowable.pending != null: return J.jnil()
                    index2 = J.jint(index2 - 1)
            if JThrowable.pending != null: return J.jnil()
            index = J.jint(index - 1)
    if JThrowable.pending != null: return J.jnil()
    return reusableList

func getAllSurroundingAt_3(geographicMapInterface, layerGeographicMapCellPosition, reusableSurroundingList):
    reusableSurroundingList.clear_0()
    if JThrowable.pending != null: return J.jnil()
    var geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.pending != null: return J.jnil()
    var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.pending != null: return J.jnil()
    var row = 0
    var column = 0
    if true:
        var index = 0
        while (index < 8):
            column = (layerGeographicMapCellPosition.getColumn_0() + self.surroundArray[index][0])
            if JThrowable.pending != null: return J.jnil()
            row = (layerGeographicMapCellPosition.getRow_0() + self.surroundArray[index][1])
            if JThrowable.pending != null: return J.jnil()
            if tiledLayer.isOnTileLayer_2(column, row):
                var geographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(column, row)
                if JThrowable.pending != null: return J.jnil()
                reusableSurroundingList.add_1(geographicMapCellPosition)
                if JThrowable.pending != null: return J.jnil()
            if JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.pending != null: return J.jnil()
    return reusableSurroundingList


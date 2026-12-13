# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name AllBinaryTiledLayer
extends Layer

const jinterfaces_AllBinaryTiledLayer = " NamedInterface PaintableInterface "
const jclassname_AllBinaryTiledLayer = "org.allbinary.game.layer.AllBinaryTiledLayer"
var cellWidth = 0
var cellHeight = 0
var halfWidth = 0
var halfHeight = 0
var halfCellWidth = 0
var halfCellHeight = 0
var dataId = null

func jfields_AllBinaryTiledLayer():
    return self

func jinit_AllBinaryTiledLayer_5(dataId, width, height, cellWidth, cellHeight):
    super.jinit_Layer_2(0, 0)
    self.jfields_AllBinaryTiledLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.dataId = dataId
    setLayerWidth_1(width)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setLayerHeight_1(height)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setPosition_3(0, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.cellWidth = cellWidth
    self.cellHeight = cellHeight
    self.halfWidth = ((getWidth_0() >> (1 & 31)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.halfHeight = ((getHeight_0() >> (1 & 31)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.halfCellWidth = ((cellWidth >> (1 & 31)))
    self.halfCellHeight = ((cellHeight >> (1 & 31)))
    return self

func setCells_1(mapTwoDArray):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Start: r: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(J.jlen(mapTwoDArray))
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" c: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(J.jlen(mapTwoDArray[0]))
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" rows: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(getRows_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" columns: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(getColumns_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "setCells")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rows = getRows_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var columns = getColumns_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var col = 0
        while (col < columns):
            if true:
                var row = 0
                while (row < rows):
                    setCell_3(col, row, mapTwoDArray[row][col])
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    row = J.jint(row + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            col = J.jint(col + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateCells_3(mapTwoDArray, fromTileId, toTileId):
    var rows = getRows_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var columns = getColumns_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var col = 0
        while (col < columns):
            if true:
                var row = 0
                while (row < rows):
                    if (fromTileId == mapTwoDArray[row][col]):
                        mapTwoDArray[row][col] = toTileId
                        setCell_3(col, row, mapTwoDArray[row][col])
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    row = J.jint(row + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            col = J.jint(col + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getName_0():
    return getClass_0().getName_0()

func paint_1(graphics):
    pass

func paintThreed_1(graphics):
    pass

func getX2_0():
    return (self.x + getWidth_0())

func getY2_0():
    return (self.y + getHeight_0())

func getZ2_0():
    return J.jd2i(((self.z + getDepth_0())))

func getCellWidth_0():
    return self.cellWidth

func getCellHeight_0():
    return self.cellHeight

func getCell_2(col, row):
    return (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getColumns_0():
    return (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getRows_0():
    return (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func setCell_3(col, row, tileIndex):
    pass

func getHalfWidth_0():
    return self.halfWidth

func getHalfHeight_0():
    return self.halfHeight

func getDataId_0():
    return self.dataId

func getHalfCellWidth_0():
    return self.halfCellWidth

func getHalfCellHeight_0():
    return self.halfCellHeight

func isOnTileLayer_2(column, row):
    if ((((getColumns_0() > column) and (getRows_0() > row)) and (row >= 0)) and (column >= 0)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getAnimatedTile_1(animationTileIndex):
    return animationTileIndex


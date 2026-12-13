# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name AllBinaryJ2METiledLayer
extends AllBinaryTiledLayer

const jinterfaces_AllBinaryJ2METiledLayer = " "
const jclassname_AllBinaryJ2METiledLayer = "org.allbinary.game.layer.AllBinaryJ2METiledLayer"
var tiledLayerP = null
var debugColor = 0
var font2 = null

func jfields_AllBinaryJ2METiledLayer():
    self.font2 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_PLAIN(), 4)
    return self

func jinit_AllBinaryJ2METiledLayer_4(dataId, tiledLayer, mapTwoDArray, debugColor):
    super.jinit_AllBinaryTiledLayer_5(dataId, tiledLayer.getWidth_0(), tiledLayer.getHeight_0(), tiledLayer.getCellWidth_0(), tiledLayer.getCellHeight_0())
    self.jfields_AllBinaryJ2METiledLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tiledLayerP = tiledLayer
    self.debugColor = debugColor
    setCells_1(mapTwoDArray)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func paint_1(graphics):
    self.tiledLayerP.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintDebug_1(graphics):
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.setFont_1(self.font2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.setColor_1(self.debugColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var x = self.tiledLayerP.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y = self.tiledLayerP.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var firstColumn = 0
    var firstRow = 0
    var totalColumns = self.tiledLayerP.getColumns_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var totalRows = self.tiledLayerP.getRows_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var x0 = x
    var tile = 0
    var tileHeight = self.tiledLayerP.getCellHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tileWidth = self.tiledLayerP.getCellWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringMaker = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var rowIndex = firstRow
        while (rowIndex < totalRows):
            x = x0
            if true:
                var columnIndex = firstColumn
                var jfor1 = true
                while true:
                    if jfor1:
                        jfor1 = false
                    else:
                        columnIndex = J.jint(columnIndex + 1)
                        x = (((int(x + tileWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if not ((columnIndex < totalColumns)): break
                    tile = self.tiledLayerP.getCell_2(columnIndex, rowIndex)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if (tile < 0):
                        tile = self.tiledLayerP.getAnimatedTile_1(tile)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if (tile == 0):
                        continue
                    tile = J.jint(tile - 1)
                    stringMaker.delete_2(0, stringMaker.length_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    graphics.drawString_4(J.d_toString_0(stringMaker.appendint_1(columnIndex).append_1(commonSeps.COMMA).appendint_1(rowIndex).append_1(commonSeps.COLON).appendint_1(tile)), (((int(x + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
                    if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            rowIndex = J.jint(rowIndex + 1)
            y = (((int(y + tileHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.setFont_1(font)
    if JThrowable.any_pending and JThrowable.pending != null: return

func moveDXY_2(dx, dy):
    self.tiledLayerP.move_2(dx, dy)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.moveDXY_2((((int(-dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPosition_3(x, y, z):
    self.tiledLayerP.setPosition_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.setPosition_3((((int(-x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTiledLayer_0():
    return self.tiledLayerP

func getCellWidth_0():
    return self.tiledLayerP.getCellWidth_0()

func getCellHeight_0():
    return self.tiledLayerP.getCellHeight_0()

func getCell_2(col, row):
    return self.tiledLayerP.getCell_2(col, row)

func getColumns_0():
    return self.tiledLayerP.getColumns_0()

func getRows_0():
    return self.tiledLayerP.getRows_0()

func setCell_3(col, row, index):
    self.tiledLayerP.setCell_3(col, row, index)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAnimatedTile_1(animationTileIndex):
    return self.tiledLayerP.getAnimatedTile_1(animationTileIndex)


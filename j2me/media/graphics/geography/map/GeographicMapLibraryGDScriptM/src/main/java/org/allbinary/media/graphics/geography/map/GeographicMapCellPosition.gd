# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name GeographicMapCellPosition
extends CellPosition

const jinterfaces_GeographicMapCellPosition = " "
const jclassname_GeographicMapCellPosition = "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"
var point = null
var midPoint = null

func jfields_GeographicMapCellPosition():
    return self

func jinit_GeographicMapCellPosition_6(column, row, columns, rows, width, height):
    super.jinit_CellPosition_4(column, row, columns, rows)
    self.jfields_GeographicMapCellPosition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var x = (((int(getColumn_0() * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var y = (((int(getRow_0() * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var pointFactory = PointFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.point = pointFactory.createXY_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.midPoint = pointFactory.createXY_2((((int(x + ((width >> (1 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + ((height >> (1 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getPoint_0():
    return self.point

func getMidPoint_0():
    return self.midPoint

func setMidPoint_1(midPoint):
    self.midPoint = midPoint


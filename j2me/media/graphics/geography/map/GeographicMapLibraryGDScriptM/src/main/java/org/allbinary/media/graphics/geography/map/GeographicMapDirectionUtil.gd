# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name GeographicMapDirectionUtil
extends JObject

const jinterfaces_GeographicMapDirectionUtil = " "
const jclassname_GeographicMapDirectionUtil = "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil"
var MESSAGE_pGeographicMapDirectionUtil = "Cell Position should have been cached!!!"
var ERROR_pGeographicMapDirectionUtil = "Error: "
var EQUAL_pGeographicMapDirectionUtil = " == "
static var instance = null
static func jget_instance():
    jclinit_GeographicMapDirectionUtil()
    return instance
static func jset_instance(value):
    jclinit_GeographicMapDirectionUtil()
    instance = value
    return value

static var jclinitstate_GeographicMapDirectionUtil = false
static func jclinit_GeographicMapDirectionUtil():
    if jclinitstate_GeographicMapDirectionUtil:
        return
    jclinitstate_GeographicMapDirectionUtil = true
    instance = GeographicMapDirectionUtil.new().jinit_GeographicMapDirectionUtil_0()

func jfields_GeographicMapDirectionUtil():
    return self

static func getInstance_0():
    jclinit_GeographicMapDirectionUtil()
    return GeographicMapDirectionUtil.instance

func jinit_GeographicMapDirectionUtil_0():
    jclinit_GeographicMapDirectionUtil()
    super.jinit_JObject_0()
    self.jfields_GeographicMapDirectionUtil()
    pass
    return self

func getDirectionFromCellPositionToAdjacentCellPosition_2(fromGeographicMapCellPosition, toGeographicMapCellPosition):
    var fromColumn = fromGeographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var fromRow = fromGeographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var goColumn = toGeographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var goRow = toGeographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var directionFactory = DirectionFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((((int(fromColumn - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goColumn):
        return directionFactory.LEFT
    elif ((((int(fromColumn + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goColumn):
        return directionFactory.RIGHT
    elif ((((int(fromRow - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goRow):
        return directionFactory.UP
    elif ((((int(fromRow + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goRow):
        return directionFactory.DOWN
    elif J.jsame(fromGeographicMapCellPosition, toGeographicMapCellPosition):
        return directionFactory.NO_DIRECTION
    elif ((fromRow == goRow) and (fromColumn == goColumn)):
        JThrowable.jraise(Exception.new().jinit_Exception_1(self.MESSAGE_pGeographicMapDirectionUtil))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return directionFactory.NOT_BORDERED_WITH

func getEightDirectionFromCellPositionToAdjacentCellPosition_2(fromGeographicMapCellPosition, toGeographicMapCellPosition):
    var fromColumn = fromGeographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var fromRow = fromGeographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var goColumn = toGeographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var goRow = toGeographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var directionFactory = DirectionFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (fromRow == goRow):
        if ((((int(fromColumn - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goColumn):
            return directionFactory.LEFT
        elif ((((int(fromColumn + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goColumn):
            return directionFactory.RIGHT
    elif ((((int(fromRow - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goRow):
        if (fromColumn == goColumn):
            return directionFactory.UP
        if ((((int(fromColumn - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goColumn):
            return directionFactory.UP_LEFT
        elif ((((int(fromColumn + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goColumn):
            return directionFactory.UP_RIGHT
    elif ((((int(fromRow + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goRow):
        if (fromColumn == goColumn):
            return directionFactory.DOWN
        if ((((int(fromColumn - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goColumn):
            return directionFactory.DOWN_LEFT
        elif ((((int(fromColumn + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == goColumn):
            return directionFactory.DOWN_RIGHT
    elif J.jsame(fromGeographicMapCellPosition, toGeographicMapCellPosition):
        return directionFactory.NO_DIRECTION
    elif ((fromRow == goRow) and (fromColumn == goColumn)):
        JThrowable.jraise(Exception.new().jinit_Exception_1(self.MESSAGE_pGeographicMapDirectionUtil))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return directionFactory.NOT_BORDERED_WITH

func getDirectionFromCellPositionToCellPosition_2(fromGeographicMapCellPosition, toGeographicMapCellPosition):
    var fromColumn = fromGeographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var fromRow = fromGeographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var goColumn = toGeographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var goRow = toGeographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var directionFactory = DirectionFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (fromColumn > goColumn):
        return directionFactory.LEFT
    elif (fromColumn < goColumn):
        return directionFactory.RIGHT
    elif (fromRow > goRow):
        return directionFactory.UP
    elif (fromRow < goRow):
        return directionFactory.DOWN
    var stringMaker = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var string = J.d_toString_0(stringMaker.append_1(CellPosition.toStringCellPosition_1(fromGeographicMapCellPosition)).append_1(" == ").append_1(CellPosition.toStringCellPosition_1(toGeographicMapCellPosition)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.delete_2(0, stringMaker.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1(J.d_toString_0(stringMaker.append_1("Error: ").append_1(string))))
    return J.jnil()

func getEightDirectionFromCellPositionToCellPosition_2(fromGeographicMapCellPosition, toGeographicMapCellPosition):
    var fromColumn = fromGeographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var fromRow = fromGeographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var goColumn = toGeographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var goRow = toGeographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var directionFactory = DirectionFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(fromGeographicMapCellPosition, toGeographicMapCellPosition):
        return directionFactory.NO_DIRECTION
    elif (fromRow == goRow):
        if (fromColumn > goColumn):
            return directionFactory.LEFT
        elif (fromColumn < goColumn):
            return directionFactory.RIGHT
    elif (fromRow > goRow):
        if (fromColumn > goColumn):
            return directionFactory.UP_LEFT
        elif (fromColumn < goColumn):
            return directionFactory.UP_RIGHT
        elif (fromColumn == goColumn):
            return directionFactory.UP
    elif (fromRow < goRow):
        if (fromColumn > goColumn):
            return directionFactory.DOWN_LEFT
        elif (fromColumn < goColumn):
            return directionFactory.DOWN_RIGHT
        elif (fromColumn == goColumn):
            return directionFactory.DOWN
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.ERROR_pGeographicMapDirectionUtil)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CellPosition.toStringCellPosition_1(fromGeographicMapCellPosition))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.EQUAL_pGeographicMapDirectionUtil)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CellPosition.toStringCellPosition_1(toGeographicMapCellPosition))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1(J.d_toString_0(stringBuffer)))
    return J.jnil()


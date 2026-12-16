# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name BasicGeographicMapUtil
extends JObject

const jinterfaces_BasicGeographicMapUtil = " "
const jclassname_BasicGeographicMapUtil = "org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_BasicGeographicMapUtil()
    return instance
static func jset_instance(value):
    jclinit_BasicGeographicMapUtil()
    instance = value
    return value

static var jclinitstate_BasicGeographicMapUtil = false
static func jclinit_BasicGeographicMapUtil():
    if jclinitstate_BasicGeographicMapUtil:
        return
    jclinitstate_BasicGeographicMapUtil = true
    instance = BasicGeographicMapUtil.new().jinit_BasicGeographicMapUtil_0()

func jfields_BasicGeographicMapUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicGeographicMapUtil_0():
    jclinit_BasicGeographicMapUtil()
    super.jinit_JObject_0()
    self.jfields_BasicGeographicMapUtil()
    return self

static func getInstance_0():
    jclinit_BasicGeographicMapUtil()
    return BasicGeographicMapUtil.instance

func getBorderingRow_2(direction, oldGeographicMapCellPosition):
    var LOCATION_CHANGE = 1
    var jsw0 = direction
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == 0:
            jfall0 = true
            return oldGeographicMapCellPosition.getRow_0()
        if jfall0 or jsw0 == 1:
            jfall0 = true
            return oldGeographicMapCellPosition.getRow_0()
        if jfall0 or jsw0 == 2:
            jfall0 = true
            return (((int(oldGeographicMapCellPosition.getRow_0() + LOCATION_CHANGE) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jfall0 or jsw0 == 3:
            jfall0 = true
            return (((int(oldGeographicMapCellPosition.getRow_0() - LOCATION_CHANGE) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jfall0 or not (jsw0 in [0, 1, 2, 3]):
            jfall0 = true
            JThrowable.jraise(Exception.new().jinit_Exception_1("Only Four Directions"))
            return 0
        break
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func getBorderingColumn_2(direction, oldGeographicMapCellPosition):
    var LOCATION_CHANGE = 1
    var jsw1 = direction
    var jfall1 = false
    while true:
        if jfall1 or jsw1 == 0:
            jfall1 = true
            return (((int(oldGeographicMapCellPosition.getColumn_0() - LOCATION_CHANGE) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jfall1 or jsw1 == 1:
            jfall1 = true
            return (((int(oldGeographicMapCellPosition.getColumn_0() + LOCATION_CHANGE) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jfall1 or jsw1 == 2:
            jfall1 = true
            return oldGeographicMapCellPosition.getColumn_0()
        if jfall1 or jsw1 == 3:
            jfall1 = true
            return oldGeographicMapCellPosition.getColumn_0()
        if jfall1 or not (jsw1 in [0, 1, 2, 3]):
            jfall1 = true
            JThrowable.jraise(Exception.new().jinit_Exception_1("Only Four Directions"))
            return 0
        break
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func isSameCellPosition_2(fromGeographicMapCellPosition, toGeographicMapCellPosition):
    var fromColumn = fromGeographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var fromRow = fromGeographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var goColumn = toGeographicMapCellPosition.getColumn_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var goRow = toGeographicMapCellPosition.getRow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((fromColumn == goColumn) and (fromRow == goRow)):
        return true
    else:
        return false

func createAllBinaryTiledLayerArray_1(geographicMapInterfaceArray):
    var tiledLayerArray = J.jnewarray(J.jlen(geographicMapInterfaceArray), null)
    return getAllBinaryTiledLayerArray_3(geographicMapInterfaceArray, tiledLayerArray, 0)

func getAllBinaryTiledLayerArray_3(geographicMapInterfaceArray, tiledLayerArray, startIndex):
    var geographicMapInterface = null
    var size = J.jlen(geographicMapInterfaceArray)
    var count = 0
    if true:
        var index = (((int(size + startIndex) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp2 = index
            if not ((jtemp2 >= startIndex)): break
            geographicMapInterface = geographicMapInterfaceArray[index]
            var jtemp1 = count
            count = J.jint(count + 1)
            tiledLayerArray[jtemp1] = geographicMapInterface.getAllBinaryTiledLayer_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return tiledLayerArray

func move_3(geographicMapInterfaceArray, dx, dy):
    var geographicMapInterface = null
    var size = J.jlen(geographicMapInterfaceArray)
    if true:
        var index = size
        var jfor1 = true
        while true:
            if jfor1:
                jfor1 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp4 = index
            if not ((jtemp4 >= 0)): break
            geographicMapInterface = geographicMapInterfaceArray[index]
            geographicMapInterface.getAllBinaryTiledLayer_0().moveDXY_2(dx, dy)
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPosition_3(geographicMapInterfaceArray, x, y):
    var geographicMapInterface = null
    var size = J.jlen(geographicMapInterfaceArray)
    if true:
        var index = size
        var jfor2 = true
        while true:
            if jfor2:
                jfor2 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp7 = index
            if not ((jtemp7 >= 0)): break
            geographicMapInterface = geographicMapInterfaceArray[index]
            geographicMapInterface.getAllBinaryTiledLayer_0().setPosition_3(x, y, geographicMapInterface.getAllBinaryTiledLayer_0().getZP_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return


# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview
class_name BasicTopViewGeographicMapCellType
extends JObject

const jinterfaces_BasicTopViewGeographicMapCellType = " "
const jclassname_BasicTopViewGeographicMapCellType = "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType"
var logUtil = null
var name = null
var cost = 0
var types = null

func jfields_BasicTopViewGeographicMapCellType():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func createType_3(name, type, cost):
    var types = BasicArrayListS.new().jinit_BasicArrayListS_1(1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    types.add_1(type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return BasicTopViewGeographicMapCellType.new().jinit_BasicTopViewGeographicMapCellType_3(name, types, cost)

func jinit_BasicTopViewGeographicMapCellType_3(name, types, cost):
    super.jinit_JObject_0()
    self.jfields_BasicTopViewGeographicMapCellType()
    var size = types.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var typeArray = J.jnewarray(size, 0)
    var typeAsInteger = null
    var type = 0
    if true:
        var index = 0
        while (index < size):
            typeAsInteger = (types.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            type = J.d_intValue_0(typeAsInteger)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if (GeographicMapCellTypeFactory.getInstance_0().getGeographicMapCellTypeArray_0()[type] == null):
                RaceTrackGeographicMapCellType.new().jinit_RaceTrackGeographicMapCellType_4(name, type, cost, 0)
                if JThrowable.any_pending and JThrowable.pending != null: return self
            else:
                pass
            if JThrowable.any_pending and JThrowable.pending != null: return self
            typeArray[index] = type
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = name
    self.cost = cost
    self.types = typeArray
    return self

func isType_1(type):
    return hasType_1(type.getType_0())

func hasType_1(type):
    var size = J.jlen(self.types)
    if true:
        var index = 0
        while (index < size):
            if (self.types[index] == type):
                return true
            index = J.jint(index + 1)
    return false

func getTypes_0():
    return self.types

func toString_0():
    var stringMaker = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(self.types)
    if true:
        var index = 0
        while (index < size):
            stringMaker.appendint_1(self.types[index]).append_1(CommonSeps.getInstance_0().COMMA)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringMaker)


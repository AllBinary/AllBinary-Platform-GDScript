# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.platform
class_name BasicPlatormGeographicMapCellType
extends JObject

const jinterfaces_BasicPlatormGeographicMapCellType = " "
const jclassname_BasicPlatormGeographicMapCellType = "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType"
var types = null

func jfields_BasicPlatormGeographicMapCellType():
    return self

static func createType_1(type):
    var types = BasicArrayListS.new().jinit_BasicArrayListS_1(1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    types.add_1(SmallIntegerSingletonFactory.getInstance_0().getAt_1(type))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType.new().jinit_BasicPlatormGeographicMapCellType_1(types)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return basicPlatormGeographicMapCellType

func jinit_BasicPlatormGeographicMapCellType_1(types):
    super.jinit_JObject_0()
    self.jfields_BasicPlatormGeographicMapCellType()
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
            GeographicMapCellType.new().jinit_GeographicMapCellType_2(type, 0)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            typeArray[index] = type
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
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


# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name GeographicMapCellType
extends JObject

const jinterfaces_GeographicMapCellType = " "
const jclassname_GeographicMapCellType = "org.allbinary.media.graphics.geography.map.GeographicMapCellType"
var logUtil = null
var type_pGeographicMapCellType = 0
static var NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = null
static func jget_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY():
    jclinit_GeographicMapCellType()
    return NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
static func jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(value):
    jclinit_GeographicMapCellType()
    NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = value
    return value
static var NULL_GEOGRAPHIC_MAP_CELL_TYPE = null
static func jget_NULL_GEOGRAPHIC_MAP_CELL_TYPE():
    jclinit_GeographicMapCellType()
    return NULL_GEOGRAPHIC_MAP_CELL_TYPE
static func jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE(value):
    jclinit_GeographicMapCellType()
    NULL_GEOGRAPHIC_MAP_CELL_TYPE = value
    return value

static var jclinitstate_GeographicMapCellType = false
static func jclinit_GeographicMapCellType():
    if jclinitstate_GeographicMapCellType:
        return
    jclinitstate_GeographicMapCellType = true
    NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = J.jnewarray(0, null)
    NULL_GEOGRAPHIC_MAP_CELL_TYPE = GeographicMapCellType.new().jinit_GeographicMapCellType_2(Integer.MIN_VALUE, 0)

func jfields_GeographicMapCellType():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GeographicMapCellType_2(type, reset):
    jclinit_GeographicMapCellType()
    super.jinit_JObject_0()
    self.jfields_GeographicMapCellType()
    self.type_pGeographicMapCellType = type
    if (type != Integer.MIN_VALUE):
        var geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if ((geographicMapCellTypeArray[type] == null) or (reset == 1)):
            geographicMapCellTypeArray[type] = self
        else:
            if (reset != J.jint(-1)):
                JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
                return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getType_0():
    return self.type_pGeographicMapCellType

func toString_0():
    return J.d_toString_0(SmallIntegerSingletonFactory.getInstance_0().getAt_1(self.type_pGeographicMapCellType))


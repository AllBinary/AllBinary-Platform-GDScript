# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name GeographicMapCellTypeFactory
extends JObject

const jinterfaces_GeographicMapCellTypeFactory = " "
const jclassname_GeographicMapCellTypeFactory = "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"
var logUtil = null
var geographicMapCellTypeArray_pGeographicMapCellTypeFactory = null
static var instance = null
static func jget_instance():
    jclinit_GeographicMapCellTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_GeographicMapCellTypeFactory()
    instance = value
    return value

static var jclinitstate_GeographicMapCellTypeFactory = false
static func jclinit_GeographicMapCellTypeFactory():
    if jclinitstate_GeographicMapCellTypeFactory:
        return
    jclinitstate_GeographicMapCellTypeFactory = true
    instance = GeographicMapCellTypeFactory.new().jinit_GeographicMapCellTypeFactory_0()

func jfields_GeographicMapCellTypeFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory = J.jnewarray(512, null)
    return self

func jinit_GeographicMapCellTypeFactory_0():
    jclinit_GeographicMapCellTypeFactory()
    super.jinit_JObject_0()
    self.jfields_GeographicMapCellTypeFactory()
    return self

static func getInstance_0():
    jclinit_GeographicMapCellTypeFactory()
    return GeographicMapCellTypeFactory.instance

func get_1(type):
    return self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory[type]

func getGeographicMapCellTypeArray_0():
    return self.geographicMapCellTypeArray_pGeographicMapCellTypeFactory

func getStartType_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func getEndType_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func getEmptyType_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func isPath_1(cellType):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false


# Generated Code Do Not Modify
# package org.allbinary.input.automation
class_name PointFactory
extends JObject

const jinterfaces_PointFactory = " "
const jclassname_PointFactory = "org.allbinary.input.automation.PointFactory"
static var pointArray = null
static func jget_pointArray():
    jclinit_PointFactory()
    return pointArray
static func jset_pointArray(value):
    jclinit_PointFactory()
    pointArray = value
    return value

static var jclinitstate_PointFactory = false
static func jclinit_PointFactory():
    if jclinitstate_PointFactory:
        return
    jclinitstate_PointFactory = true
    pointArray = J.jnewarray2(3000, 3000, null)

func jfields_PointFactory():
    return self

func jinit_PointFactory_0():
    jclinit_PointFactory()
    super.jinit_JObject_0()
    self.jfields_PointFactory()
    pass
    return self

static func getInstance_2(x, y):
    jclinit_PointFactory()
    var point = PointFactory.pointArray[x][y]
    if (point == null):
        PointFactory.pointArray[x][y] = Point.new().jinit_Point_2(x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        point = PointFactory.pointArray[x][y]
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return point


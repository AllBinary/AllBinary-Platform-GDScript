# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
class_name PointsUtil
extends JObject

const jinterfaces_PointsUtil = " "
const jclassname_PointsUtil = "org.allbinary.graphics.j2me.workarea.tools.PointsUtil"
static var instance = null
static func jget_instance():
    jclinit_PointsUtil()
    return instance
static func jset_instance(value):
    jclinit_PointsUtil()
    instance = value
    return value

static var jclinitstate_PointsUtil = false
static func jclinit_PointsUtil():
    if jclinitstate_PointsUtil:
        return
    jclinitstate_PointsUtil = true
    instance = PointsUtil.new().jinit_PointsUtil_0()

func jfields_PointsUtil():
    return self

func jinit_PointsUtil_0():
    jclinit_PointsUtil()
    super.jinit_JObject_0()
    self.jfields_PointsUtil()
    return self

static func getInstance_0():
    jclinit_PointsUtil()
    return PointsUtil.instance

func doTransforms_3(pointVector, angle, fulcrumPoint):
    return VectorRotationGenerator.getInstance_0().getListAtAngle_4(fulcrumPoint.getX_0(), fulcrumPoint.getY_0(), pointVector, AngleFactory.getInstance_0().getAt_1(J.d_intValue_0(angle)))


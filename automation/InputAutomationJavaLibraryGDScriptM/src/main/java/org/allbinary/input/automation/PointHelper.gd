# Generated Code Do Not Modify
# package org.allbinary.input.automation
class_name PointHelper
extends JObject

const jinterfaces_PointHelper = " "
const jclassname_PointHelper = "org.allbinary.input.automation.PointHelper"
static var two = 2.0
static func jget_two():
    return two
static func jset_two(value):
    two = value
    return value

func jfields_PointHelper():
    return self

func jinit_PointHelper_0():
    super.jinit_JObject_0()
    self.jfields_PointHelper()
    pass
    return self

static func getCenterPoint_1(rectangle):
    var x = (float(rectangle.getX_0()) + (float(float(rectangle.getWidth_0())) / PointHelper.two))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var y = (float(rectangle.getY_0()) + (float(float(rectangle.getHeight_0())) / PointHelper.two))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return PointFactory.getInstance_2(J.jd2i(x), J.jd2i(y))


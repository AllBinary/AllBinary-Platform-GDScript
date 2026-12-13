# Generated Code Do Not Modify
# package org.allbinary.animation
class_name PGUtil
extends JObject

const jinterfaces_PGUtil = " "
const jclassname_PGUtil = "org.allbinary.animation.PGUtil"
static var instance = null
static func jget_instance():
    jclinit_PGUtil()
    return instance
static func jset_instance(value):
    jclinit_PGUtil()
    instance = value
    return value

static var jclinitstate_PGUtil = false
static func jclinit_PGUtil():
    if jclinitstate_PGUtil:
        return
    jclinitstate_PGUtil = true
    instance = PGUtil.new().jinit_PGUtil_0()

func jfields_PGUtil():
    return self

func jinit_PGUtil_0():
    jclinit_PGUtil()
    super.jinit_JObject_0()
    self.jfields_PGUtil()
    return self

static func getInstance_0():
    jclinit_PGUtil()
    return PGUtil.instance

func flattenCubicBezier_12(x0, y0, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints):
    var fixedPoint = FixedPoint.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var steps = 10
    if true:
        var i = 1
        while (i <= steps):
            var t = fixedPoint.div_2(fixedPoint.toFixed_1(float(i)), fixedPoint.toFixed_1(steps))
            if JThrowable.any_pending and JThrowable.pending != null: return
            var mt = (fixedPoint.ONE - t)
            var mt3 = fixedPoint.mul_2(fixedPoint.mul_2(mt, mt), mt)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var mt2t3 = (3 * fixedPoint.mul_2(fixedPoint.mul_2(mt, mt), t))
            if JThrowable.any_pending and JThrowable.pending != null: return
            var mtt23 = (3 * fixedPoint.mul_2(fixedPoint.mul_2(mt, t), t))
            if JThrowable.any_pending and JThrowable.pending != null: return
            var t3 = fixedPoint.mul_2(fixedPoint.mul_2(t, t), t)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var x = (((fixedPoint.mul_2(mt3, x0) + fixedPoint.mul_2(mt2t3, x1)) + fixedPoint.mul_2(mtt23, x2)) + fixedPoint.mul_2(t3, x3))
            if JThrowable.any_pending and JThrowable.pending != null: return
            var y = (((fixedPoint.mul_2(mt3, y0) + fixedPoint.mul_2(mt2t3, y1)) + fixedPoint.mul_2(mtt23, y2)) + fixedPoint.mul_2(t3, y3))
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (count[0] < maxPoints):
                outX[count[0]] = x
                outY[count[0]] = y
                count[0] = J.jint(count[0] + 1)
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return


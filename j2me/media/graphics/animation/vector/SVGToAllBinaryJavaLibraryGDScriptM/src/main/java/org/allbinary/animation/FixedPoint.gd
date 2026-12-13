# Generated Code Do Not Modify
# package org.allbinary.animation
class_name FixedPoint
extends JObject

const jinterfaces_FixedPoint = " "
const jclassname_FixedPoint = "org.allbinary.animation.FixedPoint"
var ONE = 0
static var instance = null
static func jget_instance():
    jclinit_FixedPoint()
    return instance
static func jset_instance(value):
    jclinit_FixedPoint()
    instance = value
    return value

static var jclinitstate_FixedPoint = false
static func jclinit_FixedPoint():
    if jclinitstate_FixedPoint:
        return
    jclinitstate_FixedPoint = true
    instance = FixedPoint.new().jinit_FixedPoint_0()

func jfields_FixedPoint():
    self.ONE = J.jint(1 << (16 & 31))
    return self

func jinit_FixedPoint_0():
    jclinit_FixedPoint()
    super.jinit_JObject_0()
    self.jfields_FixedPoint()
    return self

static func getInstance_0():
    jclinit_FixedPoint()
    return FixedPoint.instance

func toFixed_1_double(val):
    return J.jd2i(((val * 65536.0)))

func toFixed_1_float(val):
    return J.jd2i((J.jtofloat(val * 65536.0)))

func mul_2(a, b):
    return J.jd2i(((((J.jd2l(a) * b)) >> (16 & 63))))

func div_2(a, b):
    return J.jd2i((J.jdiv((((J.jd2l(a)) << (16 & 63))), b)))

func toInt_1(fixed):
    return (fixed >> (16 & 31))


# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.pixel
class_name PixelDelta
extends JObject

const jinterfaces_PixelDelta = " CacheableInterface "
const jclassname_PixelDelta = "org.allbinary.media.image.comparison.pixel.PixelDelta"
var point = null
var colorDelta = null
var key = null

func jfields_PixelDelta():
    return self

func jinit_PixelDelta_2(point, colorDelta):
    super.jinit_JObject_0()
    self.jfields_PixelDelta()
    setPoint_1(point)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setColorDelta_1(colorDelta)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.key = PixelDelta.getKey_2(getPoint_0(), getColorDelta_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getKey_0():
    return self.key

static func getKey_2(point, colorDelta):
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().appendint_1(TsUtil.getInstance_0().hashCode_1(point)).append_1(CommonSeps.getInstance_0().UNDERSCORE).append_1(J.d_toString_0(colorDelta.getKey_0())))

func getPoint_0():
    return self.point

func setPoint_1(point):
    self.point = point

func getColorDelta_0():
    return self.colorDelta

func setColorDelta_1(colorDelta):
    self.colorDelta = colorDelta

func toString_0():
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("PixelDelta: Point: ").append_1(J.d_toString_0(self.point)).append_1(CommonSeps.getInstance_0().SPACE).append_1(J.d_toString_0(self.colorDelta)))


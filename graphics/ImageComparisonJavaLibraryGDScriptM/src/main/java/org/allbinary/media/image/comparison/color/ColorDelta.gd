# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.color
class_name ColorDelta
extends JObject

const jinterfaces_ColorDelta = " CacheableInterface "
const jclassname_ColorDelta = "org.allbinary.media.image.comparison.color.ColorDelta"
var rgb1 = 0
var rgb2 = 0
var key = null

func jfields_ColorDelta():
    return self

func jinit_ColorDelta_2(rgb1, rgb2):
    super.jinit_JObject_0()
    self.jfields_ColorDelta()
    setRgb1_1(rgb1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setRgb2_1(rgb2)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.key = ColorDelta.getKey_2(rgb1, rgb2)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getKey_0():
    return self.key

static func getKey_2(rgb1, rgb2):
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(Integer.toString_1(rgb1)).append_1(CommonSeps.getInstance_0().UNDERSCORE).append_1(Integer.toString_1(rgb2)))

func getRgb1_0():
    return self.rgb1

func setRgb1_1(rgb1):
    self.rgb1 = rgb1

func getRgb2_0():
    return self.rgb2

func setRgb2_1(rgb2):
    self.rgb2 = rgb2

func toString_0():
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("ColorDelta: ").append_1(StringUtil.getInstance_0().toString_1(getKey_0())).append_1(" RGB1: ").appendint_1(getRgb1_0()).append_1(" RGB2: ").appendint_1(getRgb2_0()))


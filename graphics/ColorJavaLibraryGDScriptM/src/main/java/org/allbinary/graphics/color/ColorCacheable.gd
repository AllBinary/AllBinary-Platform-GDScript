# Generated Code Do Not Modify
# package org.allbinary.graphics.color
class_name ColorCacheable
extends JObject

const jinterfaces_ColorCacheable = " CacheableInterface "
const jclassname_ColorCacheable = "org.allbinary.graphics.color.ColorCacheable"
var key = null
var color = null

func jfields_ColorCacheable():
    return self

func jinit_ColorCacheable_1(key):
    super.jinit_JObject_0()
    self.jfields_ColorCacheable()
    self.key = key
    self.color = JColor.new().jinit_JColor_1_int(J.d_intValue_0((key)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getKey_0():
    return self.key

func getColor_0():
    return self.color

func setColor_1(color):
    self.color = color


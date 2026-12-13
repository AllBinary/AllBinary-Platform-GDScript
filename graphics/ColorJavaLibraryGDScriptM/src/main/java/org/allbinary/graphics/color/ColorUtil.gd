# Generated Code Do Not Modify
# package org.allbinary.graphics.color
class_name ColorUtil
extends JObject

const jinterfaces_ColorUtil = " "
const jclassname_ColorUtil = "org.allbinary.graphics.color.ColorUtil"
static var instance = null
static func jget_instance():
    jclinit_ColorUtil()
    return instance
static func jset_instance(value):
    jclinit_ColorUtil()
    instance = value
    return value

static var jclinitstate_ColorUtil = false
static func jclinit_ColorUtil():
    if jclinitstate_ColorUtil:
        return
    jclinitstate_ColorUtil = true
    instance = ColorUtil.new().jinit_ColorUtil_0()

func jfields_ColorUtil():
    return self

func jinit_ColorUtil_0():
    jclinit_ColorUtil()
    super.jinit_JObject_0()
    self.jfields_ColorUtil()
    return self

static func getInstance_0():
    jclinit_ColorUtil()
    return ColorUtil.instance

func isGreyishOrWhiteLike_1(color):
    if (((Math.abs_1((((int(color.getRed_0() - color.getGreen_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) > 20) or (Math.abs_1((((int(color.getRed_0() - color.getBlue_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) > 20)) or (Math.abs_1((((int(color.getGreen_0() - color.getBlue_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) > 20)):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func isDark_1(color):
    if (((color.getRed_0() < 0x77) and (color.getRed_0() < 0x77)) and (color.getRed_0() < 0x77)):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false


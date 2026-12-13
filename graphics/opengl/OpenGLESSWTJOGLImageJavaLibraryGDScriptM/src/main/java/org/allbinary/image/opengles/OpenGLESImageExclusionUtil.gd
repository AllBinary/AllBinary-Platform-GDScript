# Generated Code Do Not Modify
# package org.allbinary.image.opengles
class_name OpenGLESImageExclusionUtil
extends JObject

const jinterfaces_OpenGLESImageExclusionUtil = " "
const jclassname_OpenGLESImageExclusionUtil = "org.allbinary.image.opengles.OpenGLESImageExclusionUtil"
var EXCLUSION = "font"
var list = null
static var instance = null
static func jget_instance():
    jclinit_OpenGLESImageExclusionUtil()
    return instance
static func jset_instance(value):
    jclinit_OpenGLESImageExclusionUtil()
    instance = value
    return value

static var jclinitstate_OpenGLESImageExclusionUtil = false
static func jclinit_OpenGLESImageExclusionUtil():
    if jclinitstate_OpenGLESImageExclusionUtil:
        return
    jclinitstate_OpenGLESImageExclusionUtil = true
    instance = OpenGLESImageExclusionUtil.new().jinit_OpenGLESImageExclusionUtil_0()

func jfields_OpenGLESImageExclusionUtil():
    self.list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

static func getInstance_0():
    jclinit_OpenGLESImageExclusionUtil()
    return OpenGLESImageExclusionUtil.instance

func jinit_OpenGLESImageExclusionUtil_0():
    jclinit_OpenGLESImageExclusionUtil()
    super.jinit_JObject_0()
    self.jfields_OpenGLESImageExclusionUtil()
    pass
    return self

func isCustomScaling_1(image):
    var imageName = image.getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var isNormalScaling = ((self.list.size_0() == 0) or J.s_startsWith_1(imageName, self.EXCLUSION))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if isNormalScaling:
        return false
    else:
        var size = self.list.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var name = null
        if true:
            var index = 0
            while (index < size):
                name = self.list.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if J.s_startsWith_1(imageName, name):
                    isNormalScaling = true
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if isNormalScaling:
        return false
    else:
        return true


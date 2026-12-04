# Generated Code Do Not Modify
# package org.platform.opengl
class_name OpenGLGLUUtils
extends JObject

const jinterfaces_OpenGLGLUUtils = " "
const jclassname_OpenGLGLUUtils = "org.platform.opengl.OpenGLGLUUtils"
static var instance = null
static func jget_instance():
    jclinit_OpenGLGLUUtils()
    return instance
static func jset_instance(value):
    jclinit_OpenGLGLUUtils()
    instance = value
    return value

static var jclinitstate_OpenGLGLUUtils = false
static func jclinit_OpenGLGLUUtils():
    if jclinitstate_OpenGLGLUUtils:
        return
    jclinitstate_OpenGLGLUUtils = true
    instance = OpenGLGLUUtils.new().jinit_OpenGLGLUUtils_0()

func jfields_OpenGLGLUUtils():
    return self

func jinit_OpenGLGLUUtils_0():
    jclinit_OpenGLGLUUtils()
    super.jinit_JObject_0()
    self.jfields_OpenGLGLUUtils()
    return self

static func getInstance_0():
    jclinit_OpenGLGLUUtils()
    return OpenGLGLUUtils.instance

func makeByteBuffer_2(bmp, flip):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func texImage2D_8_GL10_String_int_int_boolean_OpenGLESImage_int_boolean(gl, glVersion, target, level, generateMipMap, openGLESImage, border, flip):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func texImage2D_8_GL10_String_int_int_boolean_OpenGLBitmap_int_boolean(gl, glVersion, target, level, generateMipMap, bitmap, border, flip):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return


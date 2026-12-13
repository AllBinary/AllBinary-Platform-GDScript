# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name OpenGLLogUtil
extends JObject

const jinterfaces_OpenGLLogUtil = " "
const jclassname_OpenGLLogUtil = "org.allbinary.graphics.opengles.OpenGLLogUtil"
var MAX_TEXTURE = " Max Texture Size: "
var LOG_ERROR = "logError"
var IMAGE = " Image: "
static var instance = null
static func jget_instance():
    jclinit_OpenGLLogUtil()
    return instance
static func jset_instance(value):
    jclinit_OpenGLLogUtil()
    instance = value
    return value

static var jclinitstate_OpenGLLogUtil = false
static func jclinit_OpenGLLogUtil():
    if jclinitstate_OpenGLLogUtil:
        return
    jclinitstate_OpenGLLogUtil = true
    instance = OpenGLLogUtil.new().jinit_OpenGLLogUtil_0()

func jfields_OpenGLLogUtil():
    return self

func jinit_OpenGLLogUtil_0():
    jclinit_OpenGLLogUtil()
    super.jinit_JObject_0()
    self.jfields_OpenGLLogUtil()
    return self

static func getInstance_0():
    jclinit_OpenGLLogUtil()
    return OpenGLLogUtil.instance

func logError_1(gl):
    var error = gl.glGetError_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (error != GL10.jget_GL_NO_ERROR()):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(OpenGLStrings.getInstance_0().GL_ERROR_LABEL)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendint_1(error)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (error == 1281):
            stringBuffer.append_1(self.MAX_TEXTURE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var maxTextureSize = J.jnewarray(1, 0)
            gl.glGetIntegerv_3(GL10.jget_GL_MAX_TEXTURE_SIZE(), maxTextureSize, 0)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.appendint_1(maxTextureSize[0])
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (error == 1280):
            PreLogUtil.put_3(J.d_toString_0(stringBuffer), self, OpenGLStrings.getInstance_0().SET)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            ForcedLogUtil.log_2(J.d_toString_0(stringBuffer), self)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func logError_2(gl, image):
    var error = gl.glGetError_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (error != GL10.jget_GL_NO_ERROR()):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(OpenGLStrings.getInstance_0().GL_ERROR_LABEL)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendint_1(error)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (error == 1281):
            stringBuffer.append_1(self.MAX_TEXTURE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var maxTextureSize = J.jnewarray(1, 0)
            gl.glGetIntegerv_3(GL10.jget_GL_MAX_TEXTURE_SIZE(), maxTextureSize, 0)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.appendint_1(maxTextureSize[0])
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.IMAGE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(J.d_toString_0(image))
        if JThrowable.any_pending and JThrowable.pending != null: return
        PreLogUtil.put_3(J.d_toString_0(stringBuffer), self, self.LOG_ERROR)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return


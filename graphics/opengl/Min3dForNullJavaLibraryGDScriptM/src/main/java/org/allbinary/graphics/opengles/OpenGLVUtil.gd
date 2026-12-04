# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name OpenGLVUtil
extends OpenGLVUtilBase

const jinterfaces_OpenGLVUtil = " "
const jclassname_OpenGLVUtil = "org.allbinary.graphics.opengles.OpenGLVUtil"
static var instance = null
static func jget_instance():
    jclinit_OpenGLVUtil()
    return instance
static func jset_instance(value):
    jclinit_OpenGLVUtil()
    instance = value
    return value

static var jclinitstate_OpenGLVUtil = false
static func jclinit_OpenGLVUtil():
    if jclinitstate_OpenGLVUtil:
        return
    jclinitstate_OpenGLVUtil = true
    instance = OpenGLVUtil.new().jinit_OpenGLVUtil_0()

func jfields_OpenGLVUtil():
    return self

func jinit_OpenGLVUtil_0():
    jclinit_OpenGLVUtil()
    super.jinit_OpenGLVUtilBase_0()
    self.jfields_OpenGLVUtil()
    return self

static func getInstance_0():
    jclinit_OpenGLVUtil()
    return OpenGLVUtil.instance


# Generated Code Do Not Modify
# package org.platform.graphics
class_name OpenGLImageUtil
extends OpenGLImageUtilBase

const jinterfaces_OpenGLImageUtil = " "
const jclassname_OpenGLImageUtil = "org.platform.graphics.OpenGLImageUtil"
static var instance = null
static func jget_instance():
    jclinit_OpenGLImageUtil()
    return instance
static func jset_instance(value):
    jclinit_OpenGLImageUtil()
    instance = value
    return value

static var jclinitstate_OpenGLImageUtil = false
static func jclinit_OpenGLImageUtil():
    if jclinitstate_OpenGLImageUtil:
        return
    jclinitstate_OpenGLImageUtil = true
    instance = OpenGLImageUtil.new().jinit_OpenGLImageUtil_0()

func jfields_OpenGLImageUtil():
    return self

func jinit_OpenGLImageUtil_0():
    jclinit_OpenGLImageUtil()
    super.jinit_OpenGLImageUtilBase_0()
    self.jfields_OpenGLImageUtil()
    return self

static func getInstance_0():
    jclinit_OpenGLImageUtil()
    return OpenGLImageUtil.instance


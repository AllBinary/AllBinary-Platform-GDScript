# Generated Code Do Not Modify
# package org.allbinary.image.opengles
class_name OpenGLESImageTranslate
extends JObject

const jinterfaces_OpenGLESImageTranslate = " "
const jclassname_OpenGLESImageTranslate = "org.allbinary.image.opengles.OpenGLESImageTranslate"
static var instance = null
static func jget_instance():
    jclinit_OpenGLESImageTranslate()
    return instance
static func jset_instance(value):
    jclinit_OpenGLESImageTranslate()
    instance = value
    return value

static var jclinitstate_OpenGLESImageTranslate = false
static func jclinit_OpenGLESImageTranslate():
    if jclinitstate_OpenGLESImageTranslate:
        return
    jclinitstate_OpenGLESImageTranslate = true
    instance = OpenGLESImageTranslate.new().jinit_OpenGLESImageTranslate_0()

func jfields_OpenGLESImageTranslate():
    return self

func jinit_OpenGLESImageTranslate_0():
    jclinit_OpenGLESImageTranslate()
    super.jinit_JObject_0()
    self.jfields_OpenGLESImageTranslate()
    return self

static func getInstance_0():
    jclinit_OpenGLESImageTranslate()
    return OpenGLESImageTranslate.instance

func translate_4(gl, openGLESImage, x, y):
    openGLESImage.imageProcessor.translate_3(gl, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func translate2_2(gl, openGLESImage):
    pass


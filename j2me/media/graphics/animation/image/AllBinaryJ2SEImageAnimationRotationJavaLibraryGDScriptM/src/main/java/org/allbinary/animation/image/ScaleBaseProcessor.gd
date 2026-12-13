# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name ScaleBaseProcessor
extends JObject

const jinterfaces_ScaleBaseProcessor = " "
const jclassname_ScaleBaseProcessor = "org.allbinary.animation.image.ScaleBaseProcessor"
static var instance = null
static func jget_instance():
    jclinit_ScaleBaseProcessor()
    return instance
static func jset_instance(value):
    jclinit_ScaleBaseProcessor()
    instance = value
    return value

static var jclinitstate_ScaleBaseProcessor = false
static func jclinit_ScaleBaseProcessor():
    if jclinitstate_ScaleBaseProcessor:
        return
    jclinitstate_ScaleBaseProcessor = true
    instance = ScaleBaseProcessor.new().jinit_ScaleBaseProcessor_0()

func jfields_ScaleBaseProcessor():
    return self

func jinit_ScaleBaseProcessor_0():
    jclinit_ScaleBaseProcessor()
    super.jinit_JObject_0()
    self.jfields_ScaleBaseProcessor()
    return self

static func getInstance_0():
    jclinit_ScaleBaseProcessor()
    return ScaleBaseProcessor.instance

func update_8(originalImage, originalImageArray, imageToShowArray, index, scaleX, scaleY, maxScaleX, maxScaleY):
    pass


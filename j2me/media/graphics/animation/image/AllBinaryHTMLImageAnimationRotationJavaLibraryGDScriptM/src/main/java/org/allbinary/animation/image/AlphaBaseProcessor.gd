# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AlphaBaseProcessor
extends JObject

const jinterfaces_AlphaBaseProcessor = " "
const jclassname_AlphaBaseProcessor = "org.allbinary.animation.image.AlphaBaseProcessor"
static var instance = null
static func jget_instance():
    jclinit_AlphaBaseProcessor()
    return instance
static func jset_instance(value):
    jclinit_AlphaBaseProcessor()
    instance = value
    return value

static var jclinitstate_AlphaBaseProcessor = false
static func jclinit_AlphaBaseProcessor():
    if jclinitstate_AlphaBaseProcessor:
        return
    jclinitstate_AlphaBaseProcessor = true
    instance = AlphaBaseProcessor.new().jinit_AlphaBaseProcessor_0()

func jfields_AlphaBaseProcessor():
    return self

func jinit_AlphaBaseProcessor_0():
    jclinit_AlphaBaseProcessor()
    super.jinit_JObject_0()
    self.jfields_AlphaBaseProcessor()
    return self

static func getInstance_0():
    jclinit_AlphaBaseProcessor()
    return AlphaBaseProcessor.instance

func setAlpha_4(imageModifierUtil, originalImage, imageToShow, alpha):
    pass


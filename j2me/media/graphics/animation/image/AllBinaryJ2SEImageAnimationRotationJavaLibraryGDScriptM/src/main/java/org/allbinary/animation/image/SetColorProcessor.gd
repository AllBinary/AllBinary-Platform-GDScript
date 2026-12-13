# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name SetColorProcessor
extends ModifierBaseProcessor

const jinterfaces_SetColorProcessor = " "
const jclassname_SetColorProcessor = "org.allbinary.animation.image.SetColorProcessor"
static var instanceC = null
static func jget_instanceC():
    jclinit_SetColorProcessor()
    return instanceC
static func jset_instanceC(value):
    jclinit_SetColorProcessor()
    instanceC = value
    return value

static var jclinitstate_SetColorProcessor = false
static func jclinit_SetColorProcessor():
    if jclinitstate_SetColorProcessor:
        return
    jclinitstate_SetColorProcessor = true
    instanceC = SetColorProcessor.new().jinit_SetColorProcessor_0()

func jfields_SetColorProcessor():
    return self

func jinit_SetColorProcessor_0():
    jclinit_SetColorProcessor()
    super.jinit_ModifierBaseProcessor_0()
    self.jfields_SetColorProcessor()
    return self

static func getInstance_0():
    jclinit_SetColorProcessor()
    return SetColorProcessor.instanceC

func updateColor_5(imageModifierUtil, originalImage, imageToShow, index, basicColor):
    imageModifierUtil.setColor_4(originalImage, imageToShow, index, basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return


# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name ChangeColorProcessor
extends ModifierBaseProcessor

const jinterfaces_ChangeColorProcessor = " "
const jclassname_ChangeColorProcessor = "org.allbinary.animation.image.ChangeColorProcessor"
static var instanceC = null
static func jget_instanceC():
    jclinit_ChangeColorProcessor()
    return instanceC
static func jset_instanceC(value):
    jclinit_ChangeColorProcessor()
    instanceC = value
    return value

static var jclinitstate_ChangeColorProcessor = false
static func jclinit_ChangeColorProcessor():
    if jclinitstate_ChangeColorProcessor:
        return
    jclinitstate_ChangeColorProcessor = true
    instanceC = ChangeColorProcessor.new().jinit_ChangeColorProcessor_0()

func jfields_ChangeColorProcessor():
    return self

func jinit_ChangeColorProcessor_0():
    jclinit_ChangeColorProcessor()
    super.jinit_ModifierBaseProcessor_0()
    self.jfields_ChangeColorProcessor()
    return self

static func getInstance_0():
    jclinit_ChangeColorProcessor()
    return ChangeColorProcessor.instanceC

func updateColor_5(imageModifierUtil, originalImage, imageToShow, index, basicColor):
    imageModifierUtil.changeColor_4(originalImage, imageToShow, index, basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return


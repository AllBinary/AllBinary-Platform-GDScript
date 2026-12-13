# Generated Code Do Not Modify
# package org.allbinary.image
class_name ChoiceGroupImageUtil
extends JObject

const jinterfaces_ChoiceGroupImageUtil = " "
const jclassname_ChoiceGroupImageUtil = "org.allbinary.image.ChoiceGroupImageUtil"
static var instance = null
static func jget_instance():
    jclinit_ChoiceGroupImageUtil()
    return instance
static func jset_instance(value):
    jclinit_ChoiceGroupImageUtil()
    instance = value
    return value

static var jclinitstate_ChoiceGroupImageUtil = false
static func jclinit_ChoiceGroupImageUtil():
    if jclinitstate_ChoiceGroupImageUtil:
        return
    jclinitstate_ChoiceGroupImageUtil = true
    instance = ChoiceGroupImageUtil.new().jinit_ChoiceGroupImageUtil_0()

func jfields_ChoiceGroupImageUtil():
    return self

func jinit_ChoiceGroupImageUtil_0():
    jclinit_ChoiceGroupImageUtil()
    super.jinit_JObject_0()
    self.jfields_ChoiceGroupImageUtil()
    return self

static func getInstance_0():
    jclinit_ChoiceGroupImageUtil()
    return ChoiceGroupImageUtil.instance

func init_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var choiceGroupFactory = ChoiceGroupImageFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageArray = choiceGroupFactory.getImageArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL):
        var preResourceImageUtil = PreResourceImageUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var size = J.jlen(imageArray)
        if true:
            var index = 0
            while (index < size):
                imageArray[index] = preResourceImageUtil.encapsulate_1(imageArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        choiceGroupFactory.init_1(imageArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_1_GL(gl):
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var choiceGroupFactory = ChoiceGroupImageFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageArray = choiceGroupFactory.getImageArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL):
        var preResourceImageUtil = PreResourceImageUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var size = J.jlen(imageArray)
        if true:
            var index = 0
            while (index < size):
                preResourceImageUtil.updateGL_2(gl, imageArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    choiceGroupFactory.init_1(imageArray)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_1_Graphics(graphics):
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var choiceGroupFactory = ChoiceGroupImageFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageArray = choiceGroupFactory.getImageArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL):
        var preResourceImageUtil = PreResourceImageUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var size = J.jlen(imageArray)
        if true:
            var index = 0
            while (index < size):
                preResourceImageUtil.update_2(graphics, imageArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    choiceGroupFactory.init_1(imageArray)
    if JThrowable.any_pending and JThrowable.pending != null: return


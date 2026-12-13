# Generated Code Do Not Modify
# package org.allbinary
class_name DisposalUtil
extends JObject

const jinterfaces_DisposalUtil = " "
const jclassname_DisposalUtil = "org.allbinary.DisposalUtil"
var commonStrings = null
static var instance = null
static func jget_instance():
    jclinit_DisposalUtil()
    return instance
static func jset_instance(value):
    jclinit_DisposalUtil()
    instance = value
    return value

static var jclinitstate_DisposalUtil = false
static func jclinit_DisposalUtil():
    if jclinitstate_DisposalUtil:
        return
    jclinitstate_DisposalUtil = true
    instance = DisposalUtil.new().jinit_DisposalUtil_0()

func jfields_DisposalUtil():
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_DisposalUtil_0():
    jclinit_DisposalUtil()
    super.jinit_JObject_0()
    self.jfields_DisposalUtil()
    return self

static func getInstance_0():
    jclinit_DisposalUtil()
    return DisposalUtil.instance

func disposeImage_1(image):
    if (image == null):
        return
    if image.isMutable_0():
        var mutableImage = image
        disposeResource_1(mutableImage.getImage_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func disposeResource_1(resource):
    if (not resource.isDisposed_0()):
        System.out.println_1(self.commonStrings.CLOSE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        resource.dispose_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return


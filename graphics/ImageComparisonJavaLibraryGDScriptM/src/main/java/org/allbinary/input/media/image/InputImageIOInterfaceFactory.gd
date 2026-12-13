# Generated Code Do Not Modify
# package org.allbinary.input.media.image
class_name InputImageIOInterfaceFactory
extends JObject

const jinterfaces_InputImageIOInterfaceFactory = " "
const jclassname_InputImageIOInterfaceFactory = "org.allbinary.input.media.image.InputImageIOInterfaceFactory"

func jfields_InputImageIOInterfaceFactory():
    return self

func jinit_InputImageIOInterfaceFactory_0():
    super.jinit_JObject_0()
    self.jfields_InputImageIOInterfaceFactory()
    pass
    return self

static func getInstance_1(imageType):
    if J.jsame(imageType, InputImageType.CAPTURE):
        return CapturedImageInputOutput.new().jinit_CapturedImageInputOutput_0()
    elif J.jsame(imageType, InputImageType.COMPARISON):
        return ComparisonImageInputOutput.new().jinit_ComparisonImageInputOutput_0()
    elif J.jsame(imageType, InputImageType.MOTION):
        return MotionRectanglesImageInputOutput.new().jinit_MotionRectanglesImageInputOutput_0()
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No ImageIOInterface for: ") + J.jstrs(J.d_toString_0(imageType)))))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()


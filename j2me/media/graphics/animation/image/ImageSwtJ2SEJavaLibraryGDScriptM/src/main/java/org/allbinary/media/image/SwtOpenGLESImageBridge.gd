# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name SwtOpenGLESImageBridge
extends JObject

const jinterfaces_SwtOpenGLESImageBridge = " "
const jclassname_SwtOpenGLESImageBridge = "org.allbinary.media.image.SwtOpenGLESImageBridge"

func jfields_SwtOpenGLESImageBridge():
    return self

func jinit_SwtOpenGLESImageBridge_0():
    super.jinit_JObject_0()
    self.jfields_SwtOpenGLESImageBridge()
    pass
    return self

static func addImage_2(util, image):
    return util.addImage_1(image)

static func isCustomScaling_2(util, image):
    return util.isCustomScaling_1(image)

static func getOpenGLESImage_1(image):
    return image

static func getBitmapImage_1(image):
    return image.openGLBitmap.getImage_0()

static func asImage_1(image):
    return image


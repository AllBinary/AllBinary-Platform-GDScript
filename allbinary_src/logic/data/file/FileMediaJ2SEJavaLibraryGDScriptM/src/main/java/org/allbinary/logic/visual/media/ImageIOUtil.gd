# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
class_name ImageIOUtil
extends JObject

const jinterfaces_ImageIOUtil = " "
const jclassname_ImageIOUtil = "org.allbinary.logic.visual.media.ImageIOUtil"

func jfields_ImageIOUtil():
    return self

func jinit_ImageIOUtil_0():
    super.jinit_JObject_0()
    self.jfields_ImageIOUtil()
    return self

static func read_1(file):
    return ImageIO.read_1(AbFileNativeUtil.get_1(file))

static func write_3(renderedImage, name, file):
    return ImageIO.write_3(renderedImage, name, AbFileNativeUtil.get_1(file))


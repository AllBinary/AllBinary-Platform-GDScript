# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
class_name MediaIOUtil
extends JObject

const jinterfaces_MediaIOUtil = " "
const jclassname_MediaIOUtil = "org.allbinary.logic.visual.media.MediaIOUtil"
static var instance = null
static func jget_instance():
    jclinit_MediaIOUtil()
    return instance
static func jset_instance(value):
    jclinit_MediaIOUtil()
    instance = value
    return value

static var jclinitstate_MediaIOUtil = false
static func jclinit_MediaIOUtil():
    if jclinitstate_MediaIOUtil:
        return
    jclinitstate_MediaIOUtil = true
    instance = MediaIOUtil.new().jinit_MediaIOUtil_0()

func jfields_MediaIOUtil():
    return self

func jinit_MediaIOUtil_0():
    jclinit_MediaIOUtil()
    super.jinit_JObject_0()
    self.jfields_MediaIOUtil()
    return self

static func getInstance_0():
    jclinit_MediaIOUtil()
    return MediaIOUtil.instance

func getReaderFormatNames_0():
    return ImageIO.getReaderFormatNames_0()

func getWriterFormatNames_0():
    return ImageIO.getWriterFormatNames_0()


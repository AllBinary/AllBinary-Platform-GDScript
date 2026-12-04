# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageSwtUtil
extends JObject

const jinterfaces_ImageSwtUtil = " "
const jclassname_ImageSwtUtil = "org.allbinary.media.image.ImageSwtUtil"
static var instance = null
static func jget_instance():
    jclinit_ImageSwtUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageSwtUtil()
    instance = value
    return value

static var jclinitstate_ImageSwtUtil = false
static func jclinit_ImageSwtUtil():
    if jclinitstate_ImageSwtUtil:
        return
    jclinitstate_ImageSwtUtil = true
    instance = ImageSwtUtil.new().jinit_ImageSwtUtil_0()

func jfields_ImageSwtUtil():
    return self

func jinit_ImageSwtUtil_0():
    jclinit_ImageSwtUtil()
    super.jinit_JObject_0()
    self.jfields_ImageSwtUtil()
    return self

static func getInstance_0():
    jclinit_ImageSwtUtil()
    return ImageSwtUtil.instance


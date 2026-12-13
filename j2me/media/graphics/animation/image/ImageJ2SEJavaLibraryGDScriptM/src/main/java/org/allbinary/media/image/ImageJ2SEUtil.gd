# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageJ2SEUtil
extends JObject

const jinterfaces_ImageJ2SEUtil = " "
const jclassname_ImageJ2SEUtil = "org.allbinary.media.image.ImageJ2SEUtil"
var TRANSPARENT_COLOR = null
static var instance = null
static func jget_instance():
    jclinit_ImageJ2SEUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageJ2SEUtil()
    instance = value
    return value

static var jclinitstate_ImageJ2SEUtil = false
static func jclinit_ImageJ2SEUtil():
    if jclinitstate_ImageJ2SEUtil:
        return
    jclinitstate_ImageJ2SEUtil = true
    instance = ImageJ2SEUtil.new().jinit_ImageJ2SEUtil_0()

func jfields_ImageJ2SEUtil():
    self.TRANSPARENT_COLOR = JColor.new().jinit_JColor_4(0, 0, 0, 0)
    return self

func jinit_ImageJ2SEUtil_0():
    jclinit_ImageJ2SEUtil()
    super.jinit_JObject_0()
    self.jfields_ImageJ2SEUtil()
    return self

static func getInstance_0():
    jclinit_ImageJ2SEUtil()
    return ImageJ2SEUtil.instance


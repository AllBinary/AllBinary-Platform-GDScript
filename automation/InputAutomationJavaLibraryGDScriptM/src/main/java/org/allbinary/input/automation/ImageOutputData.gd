# Generated Code Do Not Modify
# package org.allbinary.input.automation
class_name ImageOutputData
extends JObject

const jinterfaces_ImageOutputData = " "
const jclassname_ImageOutputData = "org.allbinary.input.automation.ImageOutputData"
static var SAVE_PATH = null
static func jget_SAVE_PATH():
    jclinit_ImageOutputData()
    return SAVE_PATH
static func jset_SAVE_PATH(value):
    jclinit_ImageOutputData()
    SAVE_PATH = value
    return value

static var jclinitstate_ImageOutputData = false
static func jclinit_ImageOutputData():
    if jclinitstate_ImageOutputData:
        return
    jclinitstate_ImageOutputData = true
    SAVE_PATH = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(System.getProperty_1("user.dir")).appendchar_1(FilePathData.getInstance_0().SEPARATORCHAR).append_1("saves").appendchar_1(FilePathData.getInstance_0().SEPARATORCHAR))

func jfields_ImageOutputData():
    return self

func jinit_ImageOutputData_0():
    jclinit_ImageOutputData()
    super.jinit_JObject_0()
    self.jfields_ImageOutputData()
    pass
    return self


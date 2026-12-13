# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
class_name FileUnamedUtil
extends JObject

const jinterfaces_FileUnamedUtil = " "
const jclassname_FileUnamedUtil = "org.allbinary.logic.io.file.FileUnamedUtil"
var commonSeps = null
static var instance = null
static func jget_instance():
    jclinit_FileUnamedUtil()
    return instance
static func jset_instance(value):
    jclinit_FileUnamedUtil()
    instance = value
    return value

static var jclinitstate_FileUnamedUtil = false
static func jclinit_FileUnamedUtil():
    if jclinitstate_FileUnamedUtil:
        return
    jclinitstate_FileUnamedUtil = true
    instance = FileUnamedUtil.new().jinit_FileUnamedUtil_0()

func jfields_FileUnamedUtil():
    self.commonSeps = CommonSeps.getInstance_0()
    return self

func jinit_FileUnamedUtil_0():
    jclinit_FileUnamedUtil()
    super.jinit_JObject_0()
    self.jfields_FileUnamedUtil()
    return self

static func getInstance_0():
    jclinit_FileUnamedUtil()
    return FileUnamedUtil.instance

func process_1(string):
    var simplifiedString = J.s_toLowerCase_0(string)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    simplifiedString = J.s_replace_2(simplifiedString, self.commonSeps.SPACE, self.commonSeps.UNDERSCORE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    simplifiedString = J.s_replace_2(simplifiedString, self.commonSeps.DASH, self.commonSeps.UNDERSCORE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return simplifiedString


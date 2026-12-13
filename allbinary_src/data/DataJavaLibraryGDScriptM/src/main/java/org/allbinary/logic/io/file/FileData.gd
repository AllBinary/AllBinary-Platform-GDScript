# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
class_name FileData
extends JObject

const jinterfaces_FileData = " "
const jclassname_FileData = "org.allbinary.logic.io.file.FileData"
var NAME = "FILE_NAME"
var ISFILE = "FILE_ISFILE"
var ISDIRECTORY = "FILE_ISDIRECTORY"
var ISHIDDEN = "FILE_ISHIDDEN"
var ISABSOLUTE = "FILE_ISABSOLUTE"
var ROOT_NAME = "FILE_ROOT_NAME"
var PATH = "FILE_PATH"
var ABSOLUTE_PATH = "FILE_ABSOLUTE_PATH"
var CANONICAL_PATH = "FILE_CANONICAL_PATH"
var PARENT = "FILE_PARENT"
var MINLEN = 1
var MAXLEN = 120
var MAXIMAGEFILESIZE = 1048576
var MINIMAGEFILESIZE = 32
var MAXDOWNLOADABLEFILESIZE = 0
var MINDOWNLOADABLEFILESIZE = 1
static var instance = null
static func jget_instance():
    jclinit_FileData()
    return instance
static func jset_instance(value):
    jclinit_FileData()
    instance = value
    return value

static var jclinitstate_FileData = false
static func jclinit_FileData():
    if jclinitstate_FileData:
        return
    jclinitstate_FileData = true
    instance = FileData.new().jinit_FileData_0()

func jfields_FileData():
    self.MAXDOWNLOADABLEFILESIZE = (((int(1048576 * 20) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    return self

static func getInstance_0():
    jclinit_FileData()
    return FileData.instance

func jinit_FileData_0():
    jclinit_FileData()
    super.jinit_JObject_0()
    self.jfields_FileData()
    pass
    return self


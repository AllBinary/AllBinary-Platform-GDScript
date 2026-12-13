# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
class_name TrackedStrings
extends JObject

const jinterfaces_TrackedStrings = " "
const jclassname_TrackedStrings = "org.allbinary.logic.io.file.directory.TrackedStrings"
var TARGET_PATH_WINDOWS = "\\target\\"
var TARGET_PATH_UNIX = "/target/"
var HTML_TEMP = "HTMLTemp"
var APPLICATION = "Application"
var APP = "\\app"
var GIT_COMMAND = "git"
var CHANGE_DIRECTORY_OPTION = "-C"
var LIST_FILES_COMMAND = "ls-files"
var ERROR_UNMATCH_OPTION = "--error-unmatch"
var PATHSPEC_SEPARATOR = "--"
var SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = "-z"
static var instance = null
static func jget_instance():
    jclinit_TrackedStrings()
    return instance
static func jset_instance(value):
    jclinit_TrackedStrings()
    instance = value
    return value

static var jclinitstate_TrackedStrings = false
static func jclinit_TrackedStrings():
    if jclinitstate_TrackedStrings:
        return
    jclinitstate_TrackedStrings = true
    instance = TrackedStrings.new().jinit_TrackedStrings_0()

func jfields_TrackedStrings():
    return self

func jinit_TrackedStrings_0():
    jclinit_TrackedStrings()
    super.jinit_JObject_0()
    self.jfields_TrackedStrings()
    return self

static func getInstance_0():
    jclinit_TrackedStrings()
    return TrackedStrings.instance


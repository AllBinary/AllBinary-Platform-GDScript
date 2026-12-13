# Generated Code Do Not Modify
# package org.allbinary.logic.string
class_name ServletStrings
extends JObject

const jinterfaces_ServletStrings = " "
const jclassname_ServletStrings = "org.allbinary.logic.string.ServletStrings"
var DOPOST = "doPost"
var DOGET = "doGet"
var REQUEST_EXCEPTION = "Request Failed"
static var instance = null
static func jget_instance():
    jclinit_ServletStrings()
    return instance
static func jset_instance(value):
    jclinit_ServletStrings()
    instance = value
    return value

static var jclinitstate_ServletStrings = false
static func jclinit_ServletStrings():
    if jclinitstate_ServletStrings:
        return
    jclinitstate_ServletStrings = true
    instance = ServletStrings.new().jinit_ServletStrings_0()

func jfields_ServletStrings():
    return self

func jinit_ServletStrings_0():
    jclinit_ServletStrings()
    super.jinit_JObject_0()
    self.jfields_ServletStrings()
    return self

static func getInstance_0():
    jclinit_ServletStrings()
    return ServletStrings.instance


# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http
class_name AcceptableResponseFactory
extends JObject

const jinterfaces_AcceptableResponseFactory = " "
const jclassname_AcceptableResponseFactory = "org.allbinary.logic.communication.http.AcceptableResponseFactory"
var HTML = null
var WML = null
var VXML = null
static var instance = null
static func jget_instance():
    jclinit_AcceptableResponseFactory()
    return instance
static func jset_instance(value):
    jclinit_AcceptableResponseFactory()
    instance = value
    return value

static var jclinitstate_AcceptableResponseFactory = false
static func jclinit_AcceptableResponseFactory():
    if jclinitstate_AcceptableResponseFactory:
        return
    jclinitstate_AcceptableResponseFactory = true
    instance = AcceptableResponseFactory.new().jinit_AcceptableResponseFactory_0()

func jfields_AcceptableResponseFactory():
    self.HTML = AcceptableResponse.new().jinit_AcceptableResponse_3("text/html", "html", 0)
    self.WML = AcceptableResponse.new().jinit_AcceptableResponse_3("text/wml", "wml", 1)
    self.VXML = AcceptableResponse.new().jinit_AcceptableResponse_3("text/vxml", "vxml", 2)
    return self

func jinit_AcceptableResponseFactory_0():
    jclinit_AcceptableResponseFactory()
    super.jinit_JObject_0()
    self.jfields_AcceptableResponseFactory()
    return self

static func getInstance_0():
    jclinit_AcceptableResponseFactory()
    return AcceptableResponseFactory.instance


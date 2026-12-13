# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
class_name AbeHttpRequestInfoData
extends JObject

const jinterfaces_AbeHttpRequestInfoData = " "
const jclassname_AbeHttpRequestInfoData = "org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData"
var HTTP_USER_AGENT = "HTTP_USER_AGENT"
var REMOTE_ADDRESS = "REMOTE_ADDRESS"
var REMOTE_HOST = "REMOTE_HOST"
var REMOTE_HOST_BY_ADDRESS = "REMOTE_HOST_BY_ADDRESS"
var REMOTE_PORT = "REMOTE_PORT"
var REQUEST_FILE_PATH = "REQUEST_FILE_PATH"
static var instance = null
static func jget_instance():
    jclinit_AbeHttpRequestInfoData()
    return instance
static func jset_instance(value):
    jclinit_AbeHttpRequestInfoData()
    instance = value
    return value

static var jclinitstate_AbeHttpRequestInfoData = false
static func jclinit_AbeHttpRequestInfoData():
    if jclinitstate_AbeHttpRequestInfoData:
        return
    jclinitstate_AbeHttpRequestInfoData = true
    instance = AbeHttpRequestInfoData.new().jinit_AbeHttpRequestInfoData_0()

func jfields_AbeHttpRequestInfoData():
    return self

static func getInstance_0():
    jclinit_AbeHttpRequestInfoData()
    return AbeHttpRequestInfoData.instance

func jinit_AbeHttpRequestInfoData_0():
    jclinit_AbeHttpRequestInfoData()
    super.jinit_JObject_0()
    self.jfields_AbeHttpRequestInfoData()
    pass
    return self


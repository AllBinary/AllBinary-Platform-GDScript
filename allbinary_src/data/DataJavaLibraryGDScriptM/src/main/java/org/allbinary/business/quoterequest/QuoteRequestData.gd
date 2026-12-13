# Generated Code Do Not Modify
# package org.allbinary.business.quoterequest
class_name QuoteRequestData
extends JObject

const jinterfaces_QuoteRequestData = " "
const jclassname_QuoteRequestData = "org.allbinary.business.quoterequest.QuoteRequestData"
var ID = "QUOTEREQUEST_ID"
var PROJECT_INFO = "QUOTEREQUEST_PROJECT_INFO"
var CUSTOMER_COMMENTS = "QUOTEREQUEST_CUSTOMER_COMMENTS"
var BUDGET = "QUOTEREQUEST_BUDGET"
var TIMEFRAME = "QUOTEREQUEST_TIMEFRAME"
var COMMENTS = "QUOTEREQUEST_COMMENTS"
static var instance = null
static func jget_instance():
    jclinit_QuoteRequestData()
    return instance
static func jset_instance(value):
    jclinit_QuoteRequestData()
    instance = value
    return value

static var jclinitstate_QuoteRequestData = false
static func jclinit_QuoteRequestData():
    if jclinitstate_QuoteRequestData:
        return
    jclinitstate_QuoteRequestData = true
    instance = QuoteRequestData.new().jinit_QuoteRequestData_0()

func jfields_QuoteRequestData():
    return self

static func getInstance_0():
    jclinit_QuoteRequestData()
    return QuoteRequestData.instance

func jinit_QuoteRequestData_0():
    jclinit_QuoteRequestData()
    super.jinit_JObject_0()
    self.jfields_QuoteRequestData()
    pass
    return self


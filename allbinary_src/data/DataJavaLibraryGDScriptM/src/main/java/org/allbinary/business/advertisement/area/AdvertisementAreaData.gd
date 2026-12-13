# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.area
class_name AdvertisementAreaData
extends JObject

const jinterfaces_AdvertisementAreaData = " "
const jclassname_AdvertisementAreaData = "org.allbinary.business.advertisement.area.AdvertisementAreaData"
var NAME = "ADVERTISEMENT_NAME"
var DESCRIPTION = "ADVERTISEMENT_DESCRIPTION"
var CONSTRAINTS = "ADVERTISEMENT_CONSTRAINTS"
static var instance = null
static func jget_instance():
    jclinit_AdvertisementAreaData()
    return instance
static func jset_instance(value):
    jclinit_AdvertisementAreaData()
    instance = value
    return value

static var jclinitstate_AdvertisementAreaData = false
static func jclinit_AdvertisementAreaData():
    if jclinitstate_AdvertisementAreaData:
        return
    jclinitstate_AdvertisementAreaData = true
    instance = AdvertisementAreaData.new().jinit_AdvertisementAreaData_0()

func jfields_AdvertisementAreaData():
    return self

static func getInstance_0():
    jclinit_AdvertisementAreaData()
    return AdvertisementAreaData.instance

func jinit_AdvertisementAreaData_0():
    jclinit_AdvertisementAreaData()
    super.jinit_JObject_0()
    self.jfields_AdvertisementAreaData()
    pass
    return self


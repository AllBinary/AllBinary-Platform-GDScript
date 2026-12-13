# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
class_name AdvertisementData
extends JObject

const jinterfaces_AdvertisementData = " "
const jclassname_AdvertisementData = "org.allbinary.business.advertisement.AdvertisementData"
var NAME = "ADVERTISEMENT_NAME"
var DESCRIPTION = "ADVERTISEMENT_DESCRIPTION"
static var instance = null
static func jget_instance():
    jclinit_AdvertisementData()
    return instance
static func jset_instance(value):
    jclinit_AdvertisementData()
    instance = value
    return value

static var jclinitstate_AdvertisementData = false
static func jclinit_AdvertisementData():
    if jclinitstate_AdvertisementData:
        return
    jclinitstate_AdvertisementData = true
    instance = AdvertisementData.new().jinit_AdvertisementData_0()

func jfields_AdvertisementData():
    return self

static func getInstance_0():
    jclinit_AdvertisementData()
    return AdvertisementData.instance

func jinit_AdvertisementData_0():
    jclinit_AdvertisementData()
    super.jinit_JObject_0()
    self.jfields_AdvertisementData()
    pass
    return self


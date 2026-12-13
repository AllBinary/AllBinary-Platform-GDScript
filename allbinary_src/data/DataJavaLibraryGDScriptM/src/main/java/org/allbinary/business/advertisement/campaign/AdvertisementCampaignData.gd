# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.campaign
class_name AdvertisementCampaignData
extends JObject

const jinterfaces_AdvertisementCampaignData = " "
const jclassname_AdvertisementCampaignData = "org.allbinary.business.advertisement.campaign.AdvertisementCampaignData"
var NAME = "ADVERTISEMENTCAMPAIGN_NAME"
var DESCRIPTION = "ADVERTISEMENTCAMPAIGN_DESCRIPTION"
var CONFIG = "ADVERTISEMENTCAMPAIGN_CONFIG"
static var instance = null
static func jget_instance():
    jclinit_AdvertisementCampaignData()
    return instance
static func jset_instance(value):
    jclinit_AdvertisementCampaignData()
    instance = value
    return value

static var jclinitstate_AdvertisementCampaignData = false
static func jclinit_AdvertisementCampaignData():
    if jclinitstate_AdvertisementCampaignData:
        return
    jclinitstate_AdvertisementCampaignData = true
    instance = AdvertisementCampaignData.new().jinit_AdvertisementCampaignData_0()

func jfields_AdvertisementCampaignData():
    return self

static func getInstance_0():
    jclinit_AdvertisementCampaignData()
    return AdvertisementCampaignData.instance

func jinit_AdvertisementCampaignData_0():
    jclinit_AdvertisementCampaignData()
    super.jinit_JObject_0()
    self.jfields_AdvertisementCampaignData()
    pass
    return self


# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.campaign
class_name AdvertisementCampaign
extends JObject

const jinterfaces_AdvertisementCampaign = " AdvertisementCampaignInterface "
const jclassname_AdvertisementCampaign = "org.allbinary.business.advertisement.campaign.AdvertisementCampaign"
var hashMap = null

func jfields_AdvertisementCampaign():
    return self

func jinit_AdvertisementCampaign_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_AdvertisementCampaign()
    self.hashMap = hashMap
    return self

func getComponent_0():
    return J.jnil()

func getName_0():
    return self.hashMap.get_1(AdvertisementCampaignData.getInstance_0().NAME)

func setComponentName_1(name):
    self.hashMap.put_2(DynamicObjectData.NAME, name)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setName_1(name):
    self.hashMap.put_2(AdvertisementCampaignData.getInstance_0().NAME, name)
    if JThrowable.any_pending and JThrowable.pending != null: return

func search_1(advertisementSearchInterface):
    return J.jnil()


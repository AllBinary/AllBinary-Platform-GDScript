# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.campaign
class_name AdvertisementCampaigns
extends JObject

const jinterfaces_AdvertisementCampaigns = " AdvertisementCampaignsInterface "
const jclassname_AdvertisementCampaigns = "org.allbinary.business.advertisement.campaign.AdvertisementCampaigns"
var advertisementsVector = null

func jfields_AdvertisementCampaigns():
    return self

func jinit_AdvertisementCampaigns_1(vector):
    super.jinit_JObject_0()
    self.jfields_AdvertisementCampaigns()
    self.advertisementsVector = self.advertisementsVector
    return self

func add_1(advertisementInterface):
    self.advertisementsVector.add_1(advertisementInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func get_1(index):
    return self.advertisementsVector.get_1(index)

func size_0():
    return self.advertisementsVector.size_0()

func isEnabled_0():
    return true

func search_1(advertisementSearchInterface):
    return J.jnil()


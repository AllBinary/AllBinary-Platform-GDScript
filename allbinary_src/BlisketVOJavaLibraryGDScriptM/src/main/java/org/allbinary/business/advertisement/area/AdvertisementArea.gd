# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.area
class_name AdvertisementArea
extends JObject

const jinterfaces_AdvertisementArea = " AdvertisementAreaInterface "
const jclassname_AdvertisementArea = "org.allbinary.business.advertisement.area.AdvertisementArea"
var name = null
var storeName = null
var description = null
var advertisementAreaConstraintsInterface = null
var campaign = null

func jfields_AdvertisementArea():
    return self

func jinit_AdvertisementArea_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_AdvertisementArea()
    self.name = hashMap.get_1(AdvertisementAreaData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeName = hashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.description = hashMap.get_1(AdvertisementAreaData.getInstance_0().DESCRIPTION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var constraintsDomString = hashMap.get_1(AdvertisementAreaData.getInstance_0().CONSTRAINTS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var document = DomDocumentHelper.create_1(constraintsDomString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.advertisementAreaConstraintsInterface = AdvertisementAreaConstraints.new().jinit_AdvertisementAreaConstraints_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.campaign = hashMap.get_1(AdvertisementCampaignData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.name

func getStoreName_0():
    return self.storeName

func getDescription_0():
    return self.description

func getConstraints_0():
    return self.advertisementAreaConstraintsInterface

func getCampaign_0():
    return self.campaign

func setName_1(name):
    self.name = name

func setStoreName_1(storeName):
    self.storeName = storeName

func setDescription_1(description):
    self.description = description

func setConstraints_1(advertisementConstraintsInterface):
    self.advertisementAreaConstraintsInterface = self.advertisementAreaConstraintsInterface

func setCampaign_1(campaign):
    self.campaign = campaign


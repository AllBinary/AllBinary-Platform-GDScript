# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.area
class_name AdvertisementAreaConstraints
extends JObject

const jinterfaces_AdvertisementAreaConstraints = " AdvertisementAreaConstraintsInterface "
const jclassname_AdvertisementAreaConstraints = "org.allbinary.business.advertisement.area.AdvertisementAreaConstraints"
var displayInBrowserContraintsInterface = null
var twoDimensionConstraintsInterface = null

func jfields_AdvertisementAreaConstraints():
    return self

func jinit_AdvertisementAreaConstraints_1(document):
    super.jinit_JObject_0()
    self.jfields_AdvertisementAreaConstraints()
    var node = DomSearchHelper.getNode_2(AdvertisementAreaData.getInstance_0().NAME, document.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.displayInBrowserContraintsInterface = DisplayInBrowserContraints.new().jinit_DisplayInBrowserContraints_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.twoDimensionConstraintsInterface = TwoDimensionalConstraint.new().jinit_TwoDimensionalConstraint_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setDisplayInBrowserContraints_1(displayInBrowserContraintsInterface):
    self.displayInBrowserContraintsInterface = displayInBrowserContraintsInterface

func getTwoDimensionContraints_1(twoDimensionConstraintsInterface):
    self.twoDimensionConstraintsInterface = twoDimensionConstraintsInterface

func getDisplayInBrowserContraints_0():
    return self.displayInBrowserContraintsInterface

func getTwoDimensionContraints_0():
    return self.twoDimensionConstraintsInterface


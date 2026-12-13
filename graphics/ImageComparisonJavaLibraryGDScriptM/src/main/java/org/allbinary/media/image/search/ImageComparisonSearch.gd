# Generated Code Do Not Modify
# package org.allbinary.media.image.search
class_name ImageComparisonSearch
extends JObject

const jinterfaces_ImageComparisonSearch = " "
const jclassname_ImageComparisonSearch = "org.allbinary.media.image.search.ImageComparisonSearch"
var logUtil = null
var commonStrings = null
var isSameHeight = false
var isSameWidth = false
var pixelsThatMatch = 0
var pixelsIgnored = 0
var imageHeight = 0
var imageWidth = 0
var tolerance = 0
var nonMatchingPixelVector = null
var bufferedImages = null
var matchingPercent = J.jtofloat((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func jfields_ImageComparisonSearch():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ImageComparisonSearch_3(bufferedImage, bufferedImage2, tolerance):
    super.jinit_JObject_0()
    self.jfields_ImageComparisonSearch()
    self.nonMatchingPixelVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setBufferedImages_1(J.jnewarray(2, null))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getBufferedImages_0()[0] = bufferedImage
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getBufferedImages_0()[1] = bufferedImage2
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageHeight = bufferedImage.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageWidth = bufferedImage.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if not J.jsame(bufferedImage.getHeight_0(), bufferedImage2.getHeight_0()):
        self.isSameHeight = false
        if (self.imageHeight > bufferedImage2.getHeight_0()):
            self.imageHeight = bufferedImage2.getHeight_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.isSameHeight = true
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if not J.jsame(bufferedImage.getWidth_0(), bufferedImage2.getWidth_0()):
        self.isSameWidth = false
        if (self.imageWidth > bufferedImage2.getWidth_0()):
            self.imageWidth = bufferedImage2.getWidth_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.isSameWidth = true
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if ((not self.isSameWidth) or (not self.isSameHeight)):
        var imageUtil = ImageUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3("Images were not the same size? Most likely a resolution change.", self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3((J.jstrs("1: ") + J.jstrs(imageUtil.toString_1(bufferedImage))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3((J.jstrs("2: ") + J.jstrs(imageUtil.toString_1(bufferedImage2))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getMatchingPercent_0():
    if (self.matchingPercent == J.jtofloat((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
        self.matchingPercent = J.jtofloat(J.jtofloat(self.pixelsThatMatch) / J.jtofloat(((((int(self.imageWidth * self.imageHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    return self.matchingPercent

func add_1(pixel):
    self.nonMatchingPixelVector.add_1(pixel)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getNonMatchingPixelVector_0():
    return self.nonMatchingPixelVector

func toString_0():
    return (J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("ImageComparisonInfo: ") + J.jstrs(" Number Of Matching Pixels: "))) + J.jstr(self.pixelsThatMatch))) + J.jstrs("\nNumber Of Non-Matching Pixels: "))) + J.jstr(getNonMatchingPixelVector_0().size_0()))) + J.jstrs("\nNumber Of Pixels Ignored: "))) + J.jstr(self.pixelsIgnored))) + J.jstrs("\nMatching Percentage: "))) + J.jfloatstr(getMatchingPercent_0()))

func getBufferedImages_0():
    return self.bufferedImages

func setBufferedImages_1(bufferedImages):
    self.bufferedImages = bufferedImages

func getTolerance_0():
    return self.tolerance

func setTolerance_1(tolerance):
    self.tolerance = tolerance


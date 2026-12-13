# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.constraints
class_name NoImageComparatorConstraints
extends ImageComparatorConstraints

const jinterfaces_NoImageComparatorConstraints = " "
const jclassname_NoImageComparatorConstraints = "org.allbinary.input.automation.module.generic.constraints.NoImageComparatorConstraints"

func jfields_NoImageComparatorConstraints():
    return self

func jinit_NoImageComparatorConstraints_0():
    super.jinit_ImageComparatorConstraints_1(1)
    self.jfields_NoImageComparatorConstraints()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMaxNonMatchingPixelDeltas_1(Integer.MAX_VALUE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isColorAllowed_3(frame, point, color):
    return true

func isImageValid_1(bufferedImage):
    return true


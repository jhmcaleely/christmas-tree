#!/bin/bash

YARGINSTALLDIR="../../yarg-lang"
HOSTYARG="$YARGINSTALLDIR/bin/yarg"

TARGETUF2="yarg-sparkle.uf2"
if [ -e $TARGETUF2 ]
then
    rm $TARGETUF2
fi

cp $YARGINSTALLDIR/build/yarg-lang.uf2 $TARGETUF2
$HOSTYARG cp -fs $TARGETUF2 -src randomsparkles.ya -dest randomsparkles.ya
$HOSTYARG cp -fs $TARGETUF2 -src main.ya -dest main.ya
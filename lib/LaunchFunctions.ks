set voice to getVoice(0).
set voiceTickNote to note(480, 0.1).
set voiceTakeOffNote to note(720, 0.5).
set voice:volume to 0.5.

global function simpleCountdown {
    print "5".
    voice:play(voiceTickNote).
    wait 1.
    print "4".
    voice:play(voiceTickNote).
    wait 1.
    print "3".
    voice:play(voiceTickNote).
    wait 0.5.
    lock throttle to 1.
    print "Throttle to full".
    wait 0.5.
    print "2".
    voice:play(voiceTickNote).
    wait 1.
    print "1".
    voice:play(voiceTickNote).
    wait 1.
    print "LAUNCH!".
    voice:play(voiceTakeOffNote).
    STAGE.
    wait 2.
}

global function waitToApo {
    wait until (verticalSpeed < 0).
    print " ".
    print "Apogee Reached".
    print " ".
    wait 0.
}

global function rangeAbort {
    wait until (altitude < 30000) and (verticalSpeed < 0).
    print " ".
    print "Aborting Rocket in ...".
    print " ".
    wait 1.
    print "3".
    wait 1.
    print "2".
    wait 1.
    print "1".
    wait 1.
    abort on.
    wait 0.
}
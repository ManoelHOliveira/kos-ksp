function circularize {
    print "circularize start".
    wait 1.
    clearscreen.
    // ao atingir 100km +
    print "Aguardando altitude de 100km".
    wait until altitude > 95000.
    clearscreen.
    print "Altitude de 100km atingida.".
    lock steering to prograde.
    until ship:periapsis > 100000 {
        clearScreen.
        lock throttle to 1.

        if ship:periapsis > 100000 {
            print "Circularização completa. Satélite em orbita.".
            lock throttle to 0.
        }
    }
}
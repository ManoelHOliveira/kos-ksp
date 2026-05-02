function showinfo {
    when true then {

        lock sfspeed to ship:velocity:surface:mag.
        lock orbspeed to ship:velocity:orbit:mag.

        set lastrefresh to time:seconds.
        set avaibleT to ship:availableThrust.

        print "---------- TELEMETRY ----------" at (0, 4).

        print "Altitude: " + round(altitude) + "m" at (0, 5).
        print "Apoapsis: " + round(apoapsis) + "m" at (0, 6).
        print "Periapsis: " + round(periapsis) + "m" at (0, 7).


        print "surface m/s: " + round(sfspeed) + "m/s" at (0, 10).
        print "surface km/h: " + round(sfspeed * 3.6) + "km/h" at (0, 11).

        print "orbit m/s: " + round(orbspeed) + "m/s" at (0, 14).
        print "orbit km/h: " + round(orbspeed * 3.6) + "km/h" at (0, 15).

        print "availableThrust: " + round(avaibleT) + "m/s" at (0, 17).
        print "-------------------------------" at (0, 18).

        if time:seconds - lastrefresh > 5 {
            print "limpando tela".
            clearscreen.
            set lastrefresh to time:seconds.
        }
        preserve.
    }
}

showinfo ().
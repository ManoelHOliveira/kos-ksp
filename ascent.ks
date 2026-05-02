function ascent {
    clearscreen.

    starttelemetry().

    preparation().

    basiclaunch().

    autostage().

    cutoff().

    startcircularize().

    programloop().
}

function starttelemetry {
    runpath("0:/telemetry.ks").
}

function startcircularize {
    print "running circularize".
    runpath("0:/circularize.ks").
    circularize().
}

function preparation {
    wait 1.
    for i in range(10, 0, 1) {
        print "Preparando para lançamento...".
        print i at (0, 1).
        wait 1.
        clearscreen.
    }
}

function basiclaunch {
    clearscreen.
    print "Iniciando sequencia de lancamento...".
    wait 2.
    stage. //liga motores
    lock throttle to 1.
    clearscreen.
    wait until stage:ready. //solta clamp e ativa boosters
    stage.
    print "Decolando...".

    lock angle to 2.30969E-8 * alt:radar^2 - 0.00260747 * alt:radar + 84.783.
    lock steering to heading(90, angle).
}

function programloop {
    wait until false.
}

function autostage {
    clearscreen.

    // pegar o avaiblethrust atual
    // se o impulso (trhust) for menor que ele mesmo - 10 ele da stage automatico.
    set avt to ship:availablethrust.

    until apoapsis > 100300 {

        if ship:availablethrust < (avt - 10) {
            wait until stage:ready.
            stage.
            set avt to ship:availablethrust.
        }
        wait 0.1.

        if ship:availablethrust = 0 {
            stage.
            lock throttle to 1.
        }
    }
}

function cutoff {
    wait until apoapsis >= 100000.
    lock throttle to 0.
    print "Apoastro atingido. Cortando aceleracao...".
    wait 5.
    clearscreen.
}

ascent().
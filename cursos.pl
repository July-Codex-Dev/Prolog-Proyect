% --- Cursos ---
curso(programacion1).
curso(programacion2).
curso(estructuras).
curso(basesdedatos).
curso(ia).

% --- Seriación ---
requisito(programacion2, programacion1).
requisito(estructuras, programacion2).
requisito(basesdedatos, programacion2).
requisito(ia, estructuras).

% --- Aprobaciones del alumno ---
aprobado(alumno1, programacion1).
aprobado(alumno1, programacion2).

% --- Regla para saber si puede cursar ---
puede_cursar(Alumno, Curso) :-
    curso(Curso),
    \+ aprobado(Alumno, Curso),
    forall(requisito(Curso, Req), aprobado(Alumno, Req)).

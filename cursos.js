import org.jpl7.Query;
import org.jpl7.Term;

public class Main {
    public static void main(String[] args) {
        String path = "ruta/a/tu/archivo.pl";
        Query q1 = new Query("consult('" + path + "')");
        System.out.println("Consultado: " + (q1.hasSolution() ? "OK" : "FAIL"));

        Query q2 = new Query("puede_cursar(alumno1, Curso)");
        while (q2.hasMoreSolutions()) {
            java.util.Map<String, Term> sol = q2.nextSolution();
            System.out.println("Puede cursar: " + sol.get("Curso"));
        }
    }
}

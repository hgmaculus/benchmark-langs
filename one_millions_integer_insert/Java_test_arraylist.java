import java.util.ArrayList;

/**
 * Java_test_arraylist pushing and popping 1 million integers to and from an ArrayList
 */
public class Java_test_arraylist {

    public static void main(String[] args) {
        ArrayList<Integer> test_arraylist = new ArrayList<Integer>(1000000);

        System.out.println("Adding 1 million integers to the ArrayList...");
        for (int i = 0; i < 1000000; i++) {
            test_arraylist.add(i);
        }
        System.out.println("Finished adding integers to the ArrayList.");
        System.out.println("Removing 1 million integers from the ArrayList...");
        for (int i = 0; i < 1000000; i++) {
            test_arraylist.removeLast();
        }
        /*
        En ese código actualizaste remove(0) por removeLast() (disponible desde Java 21), 
        lo que cambia drásticamente el comportamiento del benchmark: 
        pasa de complejidad \(O(n^2)\) a \(O(n)\), haciendo que la eliminación de 1 millón 
        de enteros sea prácticamente instantánea (milisegundos en lugar de segundos).
        */
        System.out.println("Finished removing integers from the ArrayList.");

    }
}


package SessionBean;

import jakarta.ejb.Local;

/**
 * @author Santiago Parra
 */

@Local
public interface calcbeanLocal {

    Integer addition(int a, int b);

    Integer subtraction(int a, int b);

    Integer multiplication(int a, int b);

    Integer division(int a, int b);

    Integer modulo(int a, int b);

    Integer cuadrado(int a);

}

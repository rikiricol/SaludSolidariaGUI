package util;

import jakarta.servlet.http.HttpSession;
import models.Usuario;

public class RoleUtil {
	public static boolean tieneRol(HttpSession session, String... roles) {
        if (session == null) {
            return false;
        }

        Usuario usuario = (Usuario) session.getAttribute("usuario");
        if (usuario == null || usuario.getRol() == null) {
            return false;
        }

        for (String rol : roles) {
            if (usuario.getRol().equalsIgnoreCase(rol)) {
                return true;
            }
        }

        return false;
    }

    public static String obtenerRol(HttpSession session) {
        if (session == null) {
            return "";
        }

        Usuario usuario = (Usuario) session.getAttribute("usuario");
        if (usuario == null || usuario.getRol() == null) {
            return "";
        }

        return usuario.getRol();
    }

}

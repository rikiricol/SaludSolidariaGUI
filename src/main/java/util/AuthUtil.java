package util;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Usuario;

public class AuthUtil {
	
	 public static Usuario obtenerUsuario(HttpSession session) {
	        if (session == null) {
	            return null;
	        }
	        return (Usuario) session.getAttribute("usuario");
	    }

	    public static boolean tieneAcceso(HttpSession session, String... rolesPermitidos) {
	        Usuario usuario = obtenerUsuario(session);

	        if (usuario == null) {
	            return false;
	        }

	        List<String> roles = Arrays.asList(rolesPermitidos);
	        return roles.contains(usuario.getRol());
	    }

	    public static boolean validarAcceso(HttpSession session, HttpServletResponse response, String... rolesPermitidos)
	            throws IOException {

	        Usuario usuario = obtenerUsuario(session);

	        if (usuario == null) {
	            response.sendRedirect("login");
	            return false;
	        }

	        if (!tieneAcceso(session, rolesPermitidos)) {
	            response.sendRedirect("dashboard?msg=sinpermiso");
	            return false;
	        }

	        return true;
	    }
}

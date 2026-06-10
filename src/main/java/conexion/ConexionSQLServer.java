package conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionSQLServer {

	private static final String URL =
	        "jdbc:sqlserver://localhost:1433;"
	        + "databaseName=SaludSolidariaDB;"
	        + "user=sa;"    
	        + "password=sql;"   
	        + "encrypt=true;"
	        + "trustServerCertificate=true;";
	     
    static {
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("No se encontro el driver JDBC de SQL Server.", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL);
    }
}

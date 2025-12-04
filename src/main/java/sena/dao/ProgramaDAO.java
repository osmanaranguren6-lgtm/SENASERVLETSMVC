package sena.dao;

import sena.model.Programa;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO para gestionar operaciones CRUD de Programa
 */
public class ProgramaDAO {
    
    /**
     * Listar todos los programas
     */
    public List<Programa> listar() {
        List<Programa> lista = new ArrayList<>();
        String sql = "SELECT * FROM programas ORDER BY nombre";
        
        try (Connection conn = Conexion.getConnection();
             Statement stmt = conn != null ? conn.createStatement() : null;
             ResultSet rs = stmt != null ? stmt.executeQuery(sql) : null) {
            
            while (rs.next()) {
                Programa programa = new Programa();
                programa.setId(rs.getInt("id"));
                programa.setCodigo(rs.getString("codigo"));
                programa.setNombre(rs.getString("nombre"));
                programa.setNivel(rs.getString("nivel"));
                programa.setDuracion(rs.getInt("duracion"));
                programa.setEstado(rs.getString("estado"));
                programa.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                lista.add(programa);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return lista;
    }
    
    /**
     * Obtener programa por ID
     */
    public Programa obtenerPorId(int id) {
        Programa programa = null;
        String sql = "SELECT * FROM programas WHERE id = ?";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                programa = new Programa();
                programa.setId(rs.getInt("id"));
                programa.setCodigo(rs.getString("codigo"));
                programa.setNombre(rs.getString("nombre"));
                programa.setNivel(rs.getString("nivel"));
                programa.setDuracion(rs.getInt("duracion"));
                programa.setEstado(rs.getString("estado"));
                programa.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return programa;
    }
    
    /**
     * Insertar un nuevo programa
     */
    public boolean insertar(Programa programa) {
        String sql = "INSERT INTO programas (codigo, nombre, nivel, duracion, estado) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setString(1, programa.getCodigo());
            pstmt.setString(2, programa.getNombre());
            pstmt.setString(3, programa.getNivel());
            pstmt.setInt(4, programa.getDuracion());
            pstmt.setString(5, programa.getEstado());
            
            int filasAfectadas = pstmt != null ? pstmt.executeUpdate() : 0;
            return filasAfectadas > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Actualizar un programa existente
     */
    public boolean actualizar(Programa programa) {
        String sql = "UPDATE programas SET codigo = ?, nombre = ?, nivel = ?, duracion = ?, estado = ? WHERE id = ?";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setString(1, programa.getCodigo());
            pstmt.setString(2, programa.getNombre());
            pstmt.setString(3, programa.getNivel());
            pstmt.setInt(4, programa.getDuracion());
            pstmt.setString(5, programa.getEstado());
            pstmt.setInt(6, programa.getId());
            
            int filasAfectadas = pstmt != null ? pstmt.executeUpdate() : 0;
            return filasAfectadas > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Eliminar un programa
     */
    public boolean eliminar(int id) {
        String sql = "DELETE FROM programas WHERE id = ?";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setInt(1, id);
            int filasAfectadas = pstmt != null ? pstmt.executeUpdate() : 0;
            return filasAfectadas > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Buscar programas por nombre o código
     */
    public List<Programa> buscar(String criterio) {
        List<Programa> lista = new ArrayList<>();
        String sql = "SELECT * FROM programas WHERE nombre LIKE ? OR codigo LIKE ? ORDER BY nombre";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            String parametro = "%" + criterio + "%";
            pstmt.setString(1, parametro);
            pstmt.setString(2, parametro);
            
            ResultSet rs = pstmt != null ? pstmt.executeQuery() : null;
            
            while (rs.next()) {
                Programa programa = new Programa();
                programa.setId(rs.getInt("id"));
                programa.setCodigo(rs.getString("codigo"));
                programa.setNombre(rs.getString("nombre"));
                programa.setNivel(rs.getString("nivel"));
                programa.setDuracion(rs.getInt("duracion"));
                programa.setEstado(rs.getString("estado"));
                programa.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                lista.add(programa);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return lista;
    }
}

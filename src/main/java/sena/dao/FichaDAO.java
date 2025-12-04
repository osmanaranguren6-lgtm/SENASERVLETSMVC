package sena.dao;

import sena.model.Ficha;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO para gestionar operaciones CRUD de Ficha
 */
public class FichaDAO {
    
    /**
     * Listar todas las fichas con información del programa
     */
    public List<Ficha> listar() {
        List<Ficha> lista = new ArrayList<>();
        String sql = "SELECT f.*, p.nombre as programa_nombre FROM fichas f " +
                     "INNER JOIN programas p ON f.programa_id = p.id " +
                     "ORDER BY f.numero_ficha";
        
        try (Connection conn = Conexion.getConnection();
             Statement stmt = conn != null ? conn.createStatement() : null;
             ResultSet rs = stmt != null ? stmt.executeQuery(sql) : null) {
            
            while (rs.next()) {
                Ficha ficha = new Ficha();
                ficha.setId(rs.getInt("id"));
                ficha.setNumeroFicha(rs.getString("numero_ficha"));
                ficha.setProgramaId(rs.getInt("programa_id"));
                ficha.setProgramaNombre(rs.getString("programa_nombre"));
                ficha.setFechaInicio(rs.getDate("fecha_inicio"));
                ficha.setFechaFin(rs.getDate("fecha_fin"));
                ficha.setJornada(rs.getString("jornada"));
                ficha.setEstado(rs.getString("estado"));
                ficha.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                lista.add(ficha);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return lista;
    }
    
    /**
     * Obtener ficha por ID
     */
    public Ficha obtenerPorId(int id) {
        Ficha ficha = null;
        String sql = "SELECT f.*, p.nombre as programa_nombre FROM fichas f " +
                     "INNER JOIN programas p ON f.programa_id = p.id " +
                     "WHERE f.id = ?";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt != null ? pstmt.executeQuery() : null;
            
            if (rs.next()) {
                ficha = new Ficha();
                ficha.setId(rs.getInt("id"));
                ficha.setNumeroFicha(rs.getString("numero_ficha"));
                ficha.setProgramaId(rs.getInt("programa_id"));
                ficha.setProgramaNombre(rs.getString("programa_nombre"));
                ficha.setFechaInicio(rs.getDate("fecha_inicio"));
                ficha.setFechaFin(rs.getDate("fecha_fin"));
                ficha.setJornada(rs.getString("jornada"));
                ficha.setEstado(rs.getString("estado"));
                ficha.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return ficha;
    }
    
    /**
     * Insertar una nueva ficha
     */
    public boolean insertar(Ficha ficha) {
        String sql = "INSERT INTO fichas (numero_ficha, programa_id, fecha_inicio, fecha_fin, jornada, estado) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setString(1, ficha.getNumeroFicha());
            pstmt.setInt(2, ficha.getProgramaId());
            pstmt.setDate(3, ficha.getFechaInicio());
            pstmt.setDate(4, ficha.getFechaFin());
            pstmt.setString(5, ficha.getJornada());
            pstmt.setString(6, ficha.getEstado());
            
            int filasAfectadas = pstmt != null ? pstmt.executeUpdate() : 0;
            return filasAfectadas > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Actualizar una ficha existente
     */
    public boolean actualizar(Ficha ficha) {
        String sql = "UPDATE fichas SET numero_ficha = ?, programa_id = ?, fecha_inicio = ?, " +
                     "fecha_fin = ?, jornada = ?, estado = ? WHERE id = ?";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setString(1, ficha.getNumeroFicha());
            pstmt.setInt(2, ficha.getProgramaId());
            pstmt.setDate(3, ficha.getFechaInicio());
            pstmt.setDate(4, ficha.getFechaFin());
            pstmt.setString(5, ficha.getJornada());
            pstmt.setString(6, ficha.getEstado());
            pstmt.setInt(7, ficha.getId());
            
            int filasAfectadas = pstmt != null ? pstmt.executeUpdate() : 0;
            return filasAfectadas > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Eliminar una ficha
     */
    public boolean eliminar(int id) {
        String sql = "DELETE FROM fichas WHERE id = ?";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setInt(1, id);
            int filasAfectadas = pstmt.executeUpdate();
            return filasAfectadas > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Buscar fichas por número o programa
     */
    public List<Ficha> buscar(String criterio) {
        List<Ficha> lista = new ArrayList<>();
        String sql = "SELECT f.*, p.nombre as programa_nombre FROM fichas f " +
                     "INNER JOIN programas p ON f.programa_id = p.id " +
                     "WHERE f.numero_ficha LIKE ? OR p.nombre LIKE ? " +
                     "ORDER BY f.numero_ficha";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String parametro = "%" + criterio + "%";
            pstmt.setString(1, parametro);
            pstmt.setString(2, parametro);
            
            ResultSet rs = pstmt != null ? pstmt.executeQuery() : null;
            
            while (rs.next()) {
                Ficha ficha = new Ficha();
                ficha.setId(rs.getInt("id"));
                ficha.setNumeroFicha(rs.getString("numero_ficha"));
                ficha.setProgramaId(rs.getInt("programa_id"));
                ficha.setProgramaNombre(rs.getString("programa_nombre"));
                ficha.setFechaInicio(rs.getDate("fecha_inicio"));
                ficha.setFechaFin(rs.getDate("fecha_fin"));
                ficha.setJornada(rs.getString("jornada"));
                ficha.setEstado(rs.getString("estado"));
                ficha.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
                lista.add(ficha);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return lista;
    }
    
    /**
     * Contar aprendices en una ficha
     */
    public int contarAprendices(int fichaId) {
        int count = 0;
        String sql = "SELECT COUNT(*) as total FROM aprendices WHERE ficha_id = ?";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setInt(1, fichaId);
            ResultSet rs = pstmt != null ? pstmt.executeQuery() : null;
            
            if (rs.next()) {
                count = rs.getInt("total");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return count;
    }
}

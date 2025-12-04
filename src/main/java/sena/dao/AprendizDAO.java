package sena.dao;

import sena.model.Aprendiz;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO para gestionar operaciones CRUD de Aprendiz
 */
public class AprendizDAO {
    
    /**
     * Listar todos los aprendices con información de la ficha
     */
    public List<Aprendiz> listar() {
        List<Aprendiz> lista = new ArrayList<>();
        String sql = "SELECT a.*, f.numero_ficha FROM aprendices a " +
                     "INNER JOIN fichas f ON a.ficha_id = f.id " +
                     "ORDER BY a.apellidos, a.nombres";
        
        try (Connection conn = Conexion.getConnection();
             Statement stmt = conn != null ? conn.createStatement() : null;
             ResultSet rs = stmt != null ? stmt.executeQuery(sql) : null) {
            
            while (rs.next()) {
                Aprendiz aprendiz = new Aprendiz();
                aprendiz.setId(rs.getInt("id"));
                aprendiz.setTipoDocumento(rs.getString("tipo_documento"));
                aprendiz.setNumeroDocumento(rs.getString("numero_documento"));
                aprendiz.setNombres(rs.getString("nombres"));
                aprendiz.setApellidos(rs.getString("apellidos"));
                aprendiz.setEmail(rs.getString("email"));
                aprendiz.setTelefono(rs.getString("telefono"));
                aprendiz.setDireccion(rs.getString("direccion"));
                aprendiz.setFichaId(rs.getInt("ficha_id"));
                aprendiz.setFichaNumero(rs.getString("numero_ficha"));
                aprendiz.setEstado(rs.getString("estado"));
                aprendiz.setFechaRegistro(rs.getTimestamp("fecha_registro"));
                lista.add(aprendiz);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return lista;
    }
    
    /**
     * Obtener aprendiz por ID
     */
    public Aprendiz obtenerPorId(int id) {
        Aprendiz aprendiz = null;
        String sql = "SELECT a.*, f.numero_ficha FROM aprendices a " +
                     "INNER JOIN fichas f ON a.ficha_id = f.id " +
                     "WHERE a.id = ?";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt != null ? pstmt.executeQuery() : null;
            
            if (rs.next()) {
                aprendiz = new Aprendiz();
                aprendiz.setId(rs.getInt("id"));
                aprendiz.setTipoDocumento(rs.getString("tipo_documento"));
                aprendiz.setNumeroDocumento(rs.getString("numero_documento"));
                aprendiz.setNombres(rs.getString("nombres"));
                aprendiz.setApellidos(rs.getString("apellidos"));
                aprendiz.setEmail(rs.getString("email"));
                aprendiz.setTelefono(rs.getString("telefono"));
                aprendiz.setDireccion(rs.getString("direccion"));
                aprendiz.setFichaId(rs.getInt("ficha_id"));
                aprendiz.setFichaNumero(rs.getString("numero_ficha"));
                aprendiz.setEstado(rs.getString("estado"));
                aprendiz.setFechaRegistro(rs.getTimestamp("fecha_registro"));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return aprendiz;
    }
    
    /**
     * Insertar un nuevo aprendiz
     */
    public boolean insertar(Aprendiz aprendiz) {
        String sql = "INSERT INTO aprendices (tipo_documento, numero_documento, nombres, apellidos, " +
                     "email, telefono, direccion, ficha_id, estado) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setString(1, aprendiz.getTipoDocumento());
            pstmt.setString(2, aprendiz.getNumeroDocumento());
            pstmt.setString(3, aprendiz.getNombres());
            pstmt.setString(4, aprendiz.getApellidos());
            pstmt.setString(5, aprendiz.getEmail());
            pstmt.setString(6, aprendiz.getTelefono());
            pstmt.setString(7, aprendiz.getDireccion());
            pstmt.setInt(8, aprendiz.getFichaId());
            pstmt.setString(9, aprendiz.getEstado());
            
            int filasAfectadas = pstmt != null ? pstmt.executeUpdate() : 0;
            return filasAfectadas > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Actualizar un aprendiz existente
     */
    public boolean actualizar(Aprendiz aprendiz) {
        String sql = "UPDATE aprendices SET tipo_documento = ?, numero_documento = ?, nombres = ?, " +
                     "apellidos = ?, email = ?, telefono = ?, direccion = ?, ficha_id = ?, estado = ? " +
                     "WHERE id = ?";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setString(1, aprendiz.getTipoDocumento());
            pstmt.setString(2, aprendiz.getNumeroDocumento());
            pstmt.setString(3, aprendiz.getNombres());
            pstmt.setString(4, aprendiz.getApellidos());
            pstmt.setString(5, aprendiz.getEmail());
            pstmt.setString(6, aprendiz.getTelefono());
            pstmt.setString(7, aprendiz.getDireccion());
            pstmt.setInt(8, aprendiz.getFichaId());
            pstmt.setString(9, aprendiz.getEstado());
            pstmt.setInt(10, aprendiz.getId());
            
            int filasAfectadas = pstmt != null ? pstmt.executeUpdate() : 0;
            return filasAfectadas > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Eliminar un aprendiz
     */
    public boolean eliminar(int id) {
        String sql = "DELETE FROM aprendices WHERE id = ?";
        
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
     * Buscar aprendices por nombre, apellido o documento
     */
    public List<Aprendiz> buscar(String criterio) {
        List<Aprendiz> lista = new ArrayList<>();
        String sql = "SELECT a.*, f.numero_ficha FROM aprendices a " +
                     "INNER JOIN fichas f ON a.ficha_id = f.id " +
                     "WHERE a.nombres LIKE ? OR a.apellidos LIKE ? OR a.numero_documento LIKE ? " +
                     "ORDER BY a.apellidos, a.nombres";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            String parametro = "%" + criterio + "%";
            pstmt.setString(1, parametro);
            pstmt.setString(2, parametro);
            pstmt.setString(3, parametro);
            
            ResultSet rs = pstmt != null ? pstmt.executeQuery() : null;
            
            while (rs.next()) {
                Aprendiz aprendiz = new Aprendiz();
                aprendiz.setId(rs.getInt("id"));
                aprendiz.setTipoDocumento(rs.getString("tipo_documento"));
                aprendiz.setNumeroDocumento(rs.getString("numero_documento"));
                aprendiz.setNombres(rs.getString("nombres"));
                aprendiz.setApellidos(rs.getString("apellidos"));
                aprendiz.setEmail(rs.getString("email"));
                aprendiz.setTelefono(rs.getString("telefono"));
                aprendiz.setDireccion(rs.getString("direccion"));
                aprendiz.setFichaId(rs.getInt("ficha_id"));
                aprendiz.setFichaNumero(rs.getString("numero_ficha"));
                aprendiz.setEstado(rs.getString("estado"));
                aprendiz.setFechaRegistro(rs.getTimestamp("fecha_registro"));
                lista.add(aprendiz);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return lista;
    }
    
    /**
     * Listar aprendices por ficha
     */
    public List<Aprendiz> listarPorFicha(int fichaId) {
        List<Aprendiz> lista = new ArrayList<>();
        String sql = "SELECT a.*, f.numero_ficha FROM aprendices a " +
                     "INNER JOIN fichas f ON a.ficha_id = f.id " +
                     "WHERE a.ficha_id = ? " +
                     "ORDER BY a.apellidos, a.nombres";
        
        try (Connection conn = Conexion.getConnection();
             PreparedStatement pstmt = conn != null ? conn.prepareStatement(sql) : null) {
            
            pstmt.setInt(1, fichaId);
            ResultSet rs = pstmt != null ? pstmt.executeQuery() : null;
            
            while (rs.next()) {
                Aprendiz aprendiz = new Aprendiz();
                aprendiz.setId(rs.getInt("id"));
                aprendiz.setTipoDocumento(rs.getString("tipo_documento"));
                aprendiz.setNumeroDocumento(rs.getString("numero_documento"));
                aprendiz.setNombres(rs.getString("nombres"));
                aprendiz.setApellidos(rs.getString("apellidos"));
                aprendiz.setEmail(rs.getString("email"));
                aprendiz.setTelefono(rs.getString("telefono"));
                aprendiz.setDireccion(rs.getString("direccion"));
                aprendiz.setFichaId(rs.getInt("ficha_id"));
                aprendiz.setFichaNumero(rs.getString("numero_ficha"));
                aprendiz.setEstado(rs.getString("estado"));
                aprendiz.setFechaRegistro(rs.getTimestamp("fecha_registro"));
                lista.add(aprendiz);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return lista;
    }
}

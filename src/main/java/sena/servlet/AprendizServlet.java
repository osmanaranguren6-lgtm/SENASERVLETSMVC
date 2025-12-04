package sena.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import sena.dao.AprendizDAO;
import sena.dao.FichaDAO;
import sena.model.Aprendiz;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "AprendizServlet", urlPatterns = {"/aprendices"})
public class AprendizServlet extends HttpServlet {
    
    private AprendizDAO aprendizDAO;
    private FichaDAO fichaDAO;
    
    @Override
    public void init() throws ServletException {
        aprendizDAO = new AprendizDAO();
        fichaDAO = new FichaDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        if (action == null) action = "list";
        
        switch (action) {
            case "list": listarAprendices(request, response); break;
            case "search": buscarAprendices(request, response); break;
            case "edit": mostrarFormularioEditar(request, response); break;
            case "new": mostrarFormularioNuevo(request, response); break;
            case "delete": eliminarAprendiz(request, response); break;
            default: listarAprendices(request, response); break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/aprendices");
            return;
        }
        
        switch (action) {
            case "create": crearAprendiz(request, response); break;
            case "update": actualizarAprendiz(request, response); break;
            default: response.sendRedirect(request.getContextPath() + "/aprendices"); break;
        }
    }
    
    private void listarAprendices(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Aprendiz> aprendices = aprendizDAO.listar();
        request.setAttribute("aprendices", aprendices);
        request.setAttribute("titulo", "Aprendices - Sistema SENA Servlets");
        request.getRequestDispatcher("/views/aprendices/listar.jsp").forward(request, response);
    }
    
    private void buscarAprendices(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String buscar = request.getParameter("buscar");
        List<Aprendiz> aprendices;
        
        if (buscar != null && !buscar.trim().isEmpty()) {
            aprendices = aprendizDAO.buscar(buscar);
            request.setAttribute("buscar", buscar);
        } else {
            aprendices = aprendizDAO.listar();
        }
        
        request.setAttribute("aprendices", aprendices);
        request.setAttribute("titulo", "Aprendices - Sistema SENA Servlets");
        request.getRequestDispatcher("/views/aprendices/listar.jsp").forward(request, response);
    }
    
    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("fichas", fichaDAO.listar());
        request.setAttribute("titulo", "Nuevo Aprendiz - Sistema SENA Servlets");
        request.getRequestDispatcher("/views/aprendices/crear.jsp").forward(request, response);
    }
    
    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Aprendiz aprendiz = aprendizDAO.obtenerPorId(id);
            
            if (aprendiz != null) {
                request.setAttribute("aprendiz", aprendiz);
                request.setAttribute("fichas", fichaDAO.listar());
                request.setAttribute("titulo", "Editar Aprendiz - Sistema SENA Servlets");
                request.getRequestDispatcher("/views/aprendices/editar.jsp").forward(request, response);
            } else {
                HttpSession session = request.getSession();
                session.setAttribute("mensaje", "Aprendiz no encontrado");
                session.setAttribute("tipoMensaje", "danger");
                response.sendRedirect(request.getContextPath() + "/aprendices");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/aprendices");
        }
    }
    
    private void crearAprendiz(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        try {
            Aprendiz aprendiz = new Aprendiz();
            aprendiz.setTipoDocumento(request.getParameter("tipoDocumento"));
            aprendiz.setNumeroDocumento(request.getParameter("numeroDocumento"));
            aprendiz.setNombres(request.getParameter("nombres"));
            aprendiz.setApellidos(request.getParameter("apellidos"));
            aprendiz.setEmail(request.getParameter("email"));
            aprendiz.setTelefono(request.getParameter("telefono"));
            aprendiz.setDireccion(request.getParameter("direccion"));
            aprendiz.setFichaId(Integer.parseInt(request.getParameter("fichaId")));
            aprendiz.setEstado(request.getParameter("estado"));
            
            boolean resultado = aprendizDAO.insertar(aprendiz);
            
            if (resultado) {
                session.setAttribute("mensaje", "Aprendiz registrado exitosamente");
                session.setAttribute("tipoMensaje", "success");
            } else {
                session.setAttribute("mensaje", "Error al registrar el aprendiz");
                session.setAttribute("tipoMensaje", "danger");
            }
        } catch (Exception e) {
            session.setAttribute("mensaje", "Error: " + e.getMessage());
            session.setAttribute("tipoMensaje", "danger");
        }
        
        response.sendRedirect(request.getContextPath() + "/aprendices");
    }
    
    private void actualizarAprendiz(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        try {
            Aprendiz aprendiz = new Aprendiz();
            aprendiz.setId(Integer.parseInt(request.getParameter("id")));
            aprendiz.setTipoDocumento(request.getParameter("tipoDocumento"));
            aprendiz.setNumeroDocumento(request.getParameter("numeroDocumento"));
            aprendiz.setNombres(request.getParameter("nombres"));
            aprendiz.setApellidos(request.getParameter("apellidos"));
            aprendiz.setEmail(request.getParameter("email"));
            aprendiz.setTelefono(request.getParameter("telefono"));
            aprendiz.setDireccion(request.getParameter("direccion"));
            aprendiz.setFichaId(Integer.parseInt(request.getParameter("fichaId")));
            aprendiz.setEstado(request.getParameter("estado"));
            
            boolean resultado = aprendizDAO.actualizar(aprendiz);
            
            if (resultado) {
                session.setAttribute("mensaje", "Aprendiz actualizado exitosamente");
                session.setAttribute("tipoMensaje", "success");
            } else {
                session.setAttribute("mensaje", "Error al actualizar el aprendiz");
                session.setAttribute("tipoMensaje", "danger");
            }
        } catch (Exception e) {
            session.setAttribute("mensaje", "Error: " + e.getMessage());
            session.setAttribute("tipoMensaje", "danger");
        }
        
        response.sendRedirect(request.getContextPath() + "/aprendices");
    }
    
    private void eliminarAprendiz(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean resultado = aprendizDAO.eliminar(id);
            
            if (resultado) {
                session.setAttribute("mensaje", "Aprendiz eliminado exitosamente");
                session.setAttribute("tipoMensaje", "success");
            } else {
                session.setAttribute("mensaje", "Error al eliminar el aprendiz");
                session.setAttribute("tipoMensaje", "danger");
            }
        } catch (Exception e) {
            session.setAttribute("mensaje", "Error: " + e.getMessage());
            session.setAttribute("tipoMensaje", "danger");
        }
        
        response.sendRedirect(request.getContextPath() + "/aprendices");
    }
}

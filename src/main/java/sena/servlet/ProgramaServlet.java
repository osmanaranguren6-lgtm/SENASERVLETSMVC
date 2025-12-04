package sena.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import sena.dao.ProgramaDAO;
import sena.model.Programa;

import java.io.IOException;
import java.util.List;

/**
 * Servlet controlador para operaciones CRUD de Programas
 * Arquitectura MVC: Este servlet es el CONTROLADOR
 */
@WebServlet(name = "ProgramaServlet", urlPatterns = {"/programas"})
public class ProgramaServlet extends HttpServlet {
    
    private ProgramaDAO programaDAO;
    
    @Override
    public void init() throws ServletException {
        programaDAO = new ProgramaDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        if (action == null) action = "list";
        
        switch (action) {
            case "list": listarProgramas(request, response); break;
            case "search": buscarProgramas(request, response); break;
            case "edit": mostrarFormularioEditar(request, response); break;
            case "new": mostrarFormularioNuevo(request, response); break;
            case "delete": eliminarPrograma(request, response); break;
            default: listarProgramas(request, response); break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/programas");
            return;
        }
        
        switch (action) {
            case "create": crearPrograma(request, response); break;
            case "update": actualizarPrograma(request, response); break;
            default: response.sendRedirect(request.getContextPath() + "/programas"); break;
        }
    }
    
    private void listarProgramas(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Programa> programas = programaDAO.listar();
        request.setAttribute("programas", programas);
        request.setAttribute("titulo", "Programas - Sistema SENA Servlets");
        request.getRequestDispatcher("/views/programas/listar.jsp").forward(request, response);
    }
    
    private void buscarProgramas(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String buscar = request.getParameter("buscar");
        List<Programa> programas;
        
        if (buscar != null && !buscar.trim().isEmpty()) {
            programas = programaDAO.buscar(buscar);
            request.setAttribute("buscar", buscar);
        } else {
            programas = programaDAO.listar();
        }
        
        request.setAttribute("programas", programas);
        request.setAttribute("titulo", "Programas - Sistema SENA Servlets");
        request.getRequestDispatcher("/views/programas/listar.jsp").forward(request, response);
    }
    
    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("titulo", "Nuevo Programa - Sistema SENA Servlets");
        request.getRequestDispatcher("/views/programas/crear.jsp").forward(request, response);
    }
    
    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Programa programa = programaDAO.obtenerPorId(id);
            
            if (programa != null) {
                request.setAttribute("programa", programa);
                request.setAttribute("titulo", "Editar Programa - Sistema SENA Servlets");
                request.getRequestDispatcher("/views/programas/editar.jsp").forward(request, response);
            } else {
                HttpSession session = request.getSession();
                session.setAttribute("mensaje", "Programa no encontrado");
                session.setAttribute("tipoMensaje", "danger");
                response.sendRedirect(request.getContextPath() + "/programas");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/programas");
        }
    }
    
    private void crearPrograma(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        try {
            Programa programa = new Programa();
            programa.setCodigo(request.getParameter("codigo"));
            programa.setNombre(request.getParameter("nombre"));
            programa.setNivel(request.getParameter("nivel"));
            programa.setDuracion(Integer.parseInt(request.getParameter("duracion")));
            programa.setEstado(request.getParameter("estado"));
            
            boolean resultado = programaDAO.insertar(programa);
            
            if (resultado) {
                session.setAttribute("mensaje", "Programa creado exitosamente");
                session.setAttribute("tipoMensaje", "success");
            } else {
                session.setAttribute("mensaje", "Error al crear el programa");
                session.setAttribute("tipoMensaje", "danger");
            }
        } catch (Exception e) {
            session.setAttribute("mensaje", "Error: " + e.getMessage());
            session.setAttribute("tipoMensaje", "danger");
        }
        
        response.sendRedirect(request.getContextPath() + "/programas");
    }
    
    private void actualizarPrograma(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        try {
            Programa programa = new Programa();
            programa.setId(Integer.parseInt(request.getParameter("id")));
            programa.setCodigo(request.getParameter("codigo"));
            programa.setNombre(request.getParameter("nombre"));
            programa.setNivel(request.getParameter("nivel"));
            programa.setDuracion(Integer.parseInt(request.getParameter("duracion")));
            programa.setEstado(request.getParameter("estado"));
            
            boolean resultado = programaDAO.actualizar(programa);
            
            if (resultado) {
                session.setAttribute("mensaje", "Programa actualizado exitosamente");
                session.setAttribute("tipoMensaje", "success");
            } else {
                session.setAttribute("mensaje", "Error al actualizar el programa");
                session.setAttribute("tipoMensaje", "danger");
            }
        } catch (Exception e) {
            session.setAttribute("mensaje", "Error: " + e.getMessage());
            session.setAttribute("tipoMensaje", "danger");
        }
        
        response.sendRedirect(request.getContextPath() + "/programas");
    }
    
    private void eliminarPrograma(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean resultado = programaDAO.eliminar(id);
            
            if (resultado) {
                session.setAttribute("mensaje", "Programa eliminado exitosamente");
                session.setAttribute("tipoMensaje", "success");
            } else {
                session.setAttribute("mensaje", "No se puede eliminar el programa (tiene fichas asociadas)");
                session.setAttribute("tipoMensaje", "warning");
            }
        } catch (Exception e) {
            session.setAttribute("mensaje", "Error: " + e.getMessage());
            session.setAttribute("tipoMensaje", "danger");
        }
        
        response.sendRedirect(request.getContextPath() + "/programas");
    }
}

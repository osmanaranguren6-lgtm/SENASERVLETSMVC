package sena.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import sena.dao.FichaDAO;
import sena.dao.ProgramaDAO;
import sena.model.Ficha;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet(name = "FichaServlet", urlPatterns = {"/fichas"})
public class FichaServlet extends HttpServlet {
    
    private FichaDAO fichaDAO;
    private ProgramaDAO programaDAO;
    
    @Override
    public void init() throws ServletException {
        fichaDAO = new FichaDAO();
        programaDAO = new ProgramaDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        if (action == null) action = "list";
        
        switch (action) {
            case "list": listarFichas(request, response); break;
            case "search": buscarFichas(request, response); break;
            case "edit": mostrarFormularioEditar(request, response); break;
            case "new": mostrarFormularioNuevo(request, response); break;
            case "delete": eliminarFicha(request, response); break;
            default: listarFichas(request, response); break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/fichas");
            return;
        }
        
        switch (action) {
            case "create": crearFicha(request, response); break;
            case "update": actualizarFicha(request, response); break;
            default: response.sendRedirect(request.getContextPath() + "/fichas"); break;
        }
    }
    
    private void listarFichas(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Ficha> fichas = fichaDAO.listar();
        request.setAttribute("fichas", fichas);
        request.setAttribute("titulo", "Fichas - Sistema SENA Servlets");
        request.getRequestDispatcher("/views/fichas/listar.jsp").forward(request, response);
    }
    
    private void buscarFichas(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String buscar = request.getParameter("buscar");
        List<Ficha> fichas;
        
        if (buscar != null && !buscar.trim().isEmpty()) {
            fichas = fichaDAO.buscar(buscar);
            request.setAttribute("buscar", buscar);
        } else {
            fichas = fichaDAO.listar();
        }
        
        request.setAttribute("fichas", fichas);
        request.setAttribute("titulo", "Fichas - Sistema SENA Servlets");
        request.getRequestDispatcher("/views/fichas/listar.jsp").forward(request, response);
    }
    
    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("programas", programaDAO.listar());
        request.setAttribute("titulo", "Nueva Ficha - Sistema SENA Servlets");
        request.getRequestDispatcher("/views/fichas/crear.jsp").forward(request, response);
    }
    
    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Ficha ficha = fichaDAO.obtenerPorId(id);
            
            if (ficha != null) {
                request.setAttribute("ficha", ficha);
                request.setAttribute("programas", programaDAO.listar());
                request.setAttribute("titulo", "Editar Ficha - Sistema SENA Servlets");
                request.getRequestDispatcher("/views/fichas/editar.jsp").forward(request, response);
            } else {
                HttpSession session = request.getSession();
                session.setAttribute("mensaje", "Ficha no encontrada");
                session.setAttribute("tipoMensaje", "danger");
                response.sendRedirect(request.getContextPath() + "/fichas");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/fichas");
        }
    }
    
    private void crearFicha(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        try {
            Ficha ficha = new Ficha();
            ficha.setNumeroFicha(request.getParameter("numeroFicha"));
            ficha.setProgramaId(Integer.parseInt(request.getParameter("programaId")));
            Date inicio = Date.valueOf(request.getParameter("fechaInicio"));
            Date fin = Date.valueOf(request.getParameter("fechaFin"));
            if (fin.before(inicio)) {
                session.setAttribute("mensaje", "La fecha de fin debe ser posterior a la fecha de inicio");
                session.setAttribute("tipoMensaje", "danger");
                response.sendRedirect(request.getContextPath() + "/fichas?action=new");
                return;
            }
            ficha.setFechaInicio(inicio);
            ficha.setFechaFin(fin);
            ficha.setJornada(request.getParameter("jornada"));
            ficha.setEstado(request.getParameter("estado"));
            
            boolean resultado = fichaDAO.insertar(ficha);
            
            if (resultado) {
                session.setAttribute("mensaje", "Ficha creada exitosamente");
                session.setAttribute("tipoMensaje", "success");
            } else {
                session.setAttribute("mensaje", "Error al crear la ficha");
                session.setAttribute("tipoMensaje", "danger");
            }
        } catch (Exception e) {
            session.setAttribute("mensaje", "Error: " + e.getMessage());
            session.setAttribute("tipoMensaje", "danger");
        }
        
        response.sendRedirect(request.getContextPath() + "/fichas");
    }
    
    private void actualizarFicha(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        try {
            Ficha ficha = new Ficha();
            ficha.setId(Integer.parseInt(request.getParameter("id")));
            ficha.setNumeroFicha(request.getParameter("numeroFicha"));
            ficha.setProgramaId(Integer.parseInt(request.getParameter("programaId")));
            Date inicio = Date.valueOf(request.getParameter("fechaInicio"));
            Date fin = Date.valueOf(request.getParameter("fechaFin"));
            if (fin.before(inicio)) {
                session.setAttribute("mensaje", "La fecha de fin debe ser posterior a la fecha de inicio");
                session.setAttribute("tipoMensaje", "danger");
                response.sendRedirect(request.getContextPath() + "/fichas?action=edit&id=" + ficha.getId());
                return;
            }
            ficha.setFechaInicio(inicio);
            ficha.setFechaFin(fin);
            ficha.setJornada(request.getParameter("jornada"));
            ficha.setEstado(request.getParameter("estado"));
            
            boolean resultado = fichaDAO.actualizar(ficha);
            
            if (resultado) {
                session.setAttribute("mensaje", "Ficha actualizada exitosamente");
                session.setAttribute("tipoMensaje", "success");
            } else {
                session.setAttribute("mensaje", "Error al actualizar la ficha");
                session.setAttribute("tipoMensaje", "danger");
            }
        } catch (Exception e) {
            session.setAttribute("mensaje", "Error: " + e.getMessage());
            session.setAttribute("tipoMensaje", "danger");
        }
        
        response.sendRedirect(request.getContextPath() + "/fichas");
    }
    
    private void eliminarFicha(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean resultado = fichaDAO.eliminar(id);
            
            if (resultado) {
                session.setAttribute("mensaje", "Ficha eliminada exitosamente");
                session.setAttribute("tipoMensaje", "success");
            } else {
                session.setAttribute("mensaje", "No se puede eliminar la ficha (tiene aprendices asociados)");
                session.setAttribute("tipoMensaje", "warning");
            }
        } catch (Exception e) {
            session.setAttribute("mensaje", "Error: " + e.getMessage());
            session.setAttribute("tipoMensaje", "danger");
        }
        
        response.sendRedirect(request.getContextPath() + "/fichas");
    }
}

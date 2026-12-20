package resources;
import dao.MovieDao;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/** Example Servlet -> DAO -> JSP path, separate from the static demo GUI. */
public class MovieController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    @Override protected void doGet(HttpServletRequest request,
            HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("movies", new MovieDao().getMovies());
        request.getRequestDispatcher("/movieCatalog.jsp").forward(request, response);
    }
}

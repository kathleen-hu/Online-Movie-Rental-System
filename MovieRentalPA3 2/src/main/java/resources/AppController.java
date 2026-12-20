package resources;
import dao.CustomerDao;
import dao.MovieDao;
import dao.AccountDao;
import dao.ActorDao;
import dao.EmployeeDao;
import dao.OrderDao;
import dao.LoginDao;
import model.Customer;
import model.Account;
import java.io.IOException;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.Movie;

/** Routes the simple GUI through Java DAOs. No movie/customer rows are embedded in the JSP. */
public class AppController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final MovieDao movies = new MovieDao();
    private final CustomerDao customers = new CustomerDao();
    private final LoginDao logins = new LoginDao();
    private final AccountDao accounts = new AccountDao();
    private final ActorDao actors = new ActorDao();
    private final EmployeeDao employees = new EmployeeDao();
    private static final Set<String> VIEWS = new HashSet<>(Arrays.asList("movies", "queue", "rentals",
            "recommendations", "customers", "inventory", "account", "accounts", "actors", "employees",
            "orders"));
    private OrderDao orders(HttpSession session) {
        OrderDao dao = (OrderDao) session.getAttribute("orderDao");
        if (dao == null) {
            dao = new OrderDao();
            session.setAttribute("orderDao", dao);
        }
        return dao;
    }
    private String initial(String role) {
        return "manager".equals(role)?"inventory": "representative".equals(role)?"customers":"account";
    }
    private boolean allowed(String role, String view) {
        if ("customer".equals(role))return Arrays.asList("account", "movies", "queue", "rentals",
                "recommendations").contains(view);
        if ("representative".equals(role))return Arrays.asList("customers", "accounts", "orders", "movies",
                "employees").contains(view);
        return "manager".equals(role)&&Arrays.asList("inventory", "customers", "accounts", "actors",
                "employees", "orders").contains(view);
    }
    private int intParam(String raw) {
        try {
            return Integer.parseInt(raw);
        }
        catch (Exception e) {
            return -1;
        }
    }
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp)throws ServletException,
            IOException{
        HttpSession session = req.getSession();
        String role = (String)session.getAttribute("role");
        if (role==null) {
            req.getRequestDispatcher("/WEB-INF/views/app.jsp").forward(req, resp);
            return;
        }
        String view = req.getParameter("view");
        if (!VIEWS.contains(view)||!allowed(role, view))view = initial(role);
        String previous = (String)session.getAttribute("view");
        if (previous!=null&&!previous.equals(view))session.setAttribute("previousView", previous);
        session.setAttribute("view", view);
        OrderDao orderDao = orders(session);
        String search = req.getParameter("search");
        String genre = req.getParameter("genre");
        String actor = req.getParameter("actor");
        req.setAttribute("view", view);
        req.setAttribute("search", search==null?"":search);
        req.setAttribute("genre", genre==null?"":genre);
        req.setAttribute("actor", actor==null?"":actor);
        req.setAttribute("movies", movies.searchMovies(search, genre, actor));
        req.setAttribute("inventory", movies.getComprehensiveMovies());
        req.setAttribute("bestSellers", movies.getBestSellingMovies());
        if ("manager".equals(role) || "representative".equals(role)) {
            req.setAttribute("customers", customers.getCustomers());
        }
        if ("customers".equals(view)) {
            if ("representative".equals(role)) {
                req.setAttribute("mailingList", customers.getMailingList());
                String editCustomerId = req.getParameter("editCustomerId");

                if (editCustomerId != null && !editCustomerId.isEmpty()) {
                    req.setAttribute("editCustomer", customers.getCustomer(editCustomerId));
                }

                String customerId = req.getParameter("customerId");

                if (customerId != null && !customerId.isEmpty()) {
                    req.setAttribute("customerSuggestions", movies.getRecommendations(customerId));
                    req.setAttribute("selectedCustomerId", customerId);
                }
            }

            if ("manager".equals(role)) {
                req.setAttribute("mostActiveCustomers", customers.getMostActiveCustomers());
            }
        }
        if ("manager".equals(role) || "representative".equals(role)) {
            req.setAttribute("accounts", accounts.getAccounts());
        }
        req.setAttribute("actors", actors.getActors());
        if ("manager".equals(role)) {
            req.setAttribute("employees", employees.getEmployees(true));
            req.setAttribute("busiestRepresentatives", employees.getBusiestRepresentatives());
        } else if ("representative".equals(role)) {
            req.setAttribute("employees", employees.getEmployees(false));
        }
        if ("manager".equals(role) || "representative".equals(role)) {
            req.setAttribute("orders", orderDao.getOrders());
        }
        if ("manager".equals(role) && "orders".equals(view)) {

            String month = req.getParameter("month");

            if (month != null && !month.isEmpty()) {

                req.setAttribute("monthlySales", orderDao.getMonthlySales(month + "-01"));
                req.setAttribute("selectedMonth", month);
            }

            String reportType = req.getParameter("reportType");

            if (reportType != null && !reportType.isEmpty()) {

                String movieName = req.getParameter("movieName");
                String movieType = req.getParameter("movieType");
                String firstName = req.getParameter("firstName");
                String lastName = req.getParameter("lastName");

                req.setAttribute("rentalReport", orderDao.getRentalReport(reportType, movieName, movieType, firstName, lastName));
                req.setAttribute("reportType", reportType);
            }
        }
        Integer number = (Integer)session.getAttribute("accountNo");
        if (number!=null) {
            Account a = accounts.getAccount(number);
            req.setAttribute("myAccount", a);
            req.setAttribute("myCustomer", a==null?null:customers.getCustomer(a.getCustomerId()));
            if (a != null && "customer".equals(role)) {
                req.setAttribute("recommendations", movies.getRecommendations(a.getCustomerId()));
            }
        }
        List<Movie> queued = new ArrayList<>();

        if (number != null && "customer".equals(role)) {

            for (Integer id : orderDao.getQueue(number)) {

                Movie m = movies.getMovie(id);

                if (m != null) {
                    queued.add(m);
                }
            }
        }

        req.setAttribute("queue", queued);
        if (number != null) {
            req.setAttribute("active", orderDao.getActiveByAccount(number));
            req.setAttribute("history", orderDao.getHistoryByAccount(number));
        }
        Map<Integer, String> movieTitles = new HashMap<>();
        for (Movie movie : movies.getMovies()) {
            movieTitles.put(movie.getId(), movie.getTitle());
        }
        req.setAttribute("movieTitles", movieTitles);
        Map<Integer, Integer> available = new HashMap<>();

        for (Movie m : movies.getComprehensiveMovies()) {
            available.put(m.getId(), m.getAvailableCopies());
        }
        req.setAttribute("available", available);
        req.setAttribute("orderDao", orderDao);
        String notice = (String)session.getAttribute("notice");
        session.removeAttribute("notice");
        req.setAttribute("notice", notice);
        req.getRequestDispatcher("/WEB-INF/views/app.jsp").forward(req, resp);
    }
    @Override protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)throws ServletException, IOException{
        req.setCharacterEncoding("UTF-8");
        HttpSession s = req.getSession();
        String action = req.getParameter("action");
        if ("logout".equals(action)) {
            s.invalidate();
            resp.sendRedirect(req.getContextPath()+"/app");
            return;
        }
        if ("login".equals(action)) {
            String username = req.getParameter("username"), password = req.getParameter("password");
            String role = logins.login(username, password);
            if (role==null) {
                s.setAttribute("notice",
                        "Invalid demo login. Try lewis, victor, representative, or manager.");
            }
            else {
                s.invalidate();
                s = req.getSession(true);
                s.setAttribute("username", username.trim());
                s.setAttribute("role", role);
                s.setAttribute("orderDao", new OrderDao());
                if ("customer".equals(role)) {

                    int accountNo = logins.accountNo(username.trim());

                    Account account = accounts.getAccount(accountNo);

                    if (account == null) {
                        s.invalidate();
                        resp.sendRedirect(req.getContextPath() + "/app");
                        return;
                    }

                    s.setAttribute("accountNo", accountNo);
                    s.setAttribute("customerId", account.getCustomerId());
                }
            }
            resp.sendRedirect(req.getContextPath()+"/app");
            return;
        }
        String role = (String)s.getAttribute("role");
        if (role==null) {
            resp.sendRedirect(req.getContextPath()+"/app");
            return;
        }
        OrderDao d = orders(s);
        int movieId = intParam(req.getParameter("movieId"));
        String notice = "";
        if ("manager".equals(role)) {
            try {
                if ("addMovie".equals(action)) {
                    movies.addMovie(movieId, req.getParameter("title"), req.getParameter("genre"), Double.parseDouble(req.getParameter("fee")), intParam(req.getParameter("copies")), intParam(req.getParameter("rating")));
                    notice = "Movie added successfully.";
                }
                else if ("editMovie".equals(action)) {
                    movies.editMovie(movieId, req.getParameter("title"), req.getParameter("genre"), Double.parseDouble(req.getParameter("fee")), intParam(req.getParameter("copies")), intParam(req.getParameter("rating")));
                    notice = "Movie updated successfully.";
                }
                else if ("deleteMovie".equals(action)) {
                    movies.deleteMovie(movieId);
                    notice = "Movie deleted successfully.";
                }
            } catch (RuntimeException e) {
                notice = "Movie transaction failed. Check the movie information and existing rental records.";
            }
        }
        if ("manager".equals(role)) {
            try {
                if ("addActor".equals(action)) {
                    actors.addActor(intParam(req.getParameter("actorId")), req.getParameter("actorName"), req.getParameter("gender"), intParam(req.getParameter("age")), intParam(req.getParameter("rating")));
                    notice = "Actor added successfully.";
                } else if ("editActor".equals(action)) {
                    actors.editActor(intParam(req.getParameter("actorId")), intParam(req.getParameter("age")), intParam(req.getParameter("rating")));
                    notice = "Actor updated successfully.";
                } else if ("deleteActor".equals(action)) {
                    actors.deleteActor(intParam(req.getParameter("actorId")));
                    notice = "Actor deleted successfully.";
                } else if ("addActorToMovie".equals(action)) {
                    actors.addActorToMovie(movieId, intParam(req.getParameter("actorId")));
                    notice = "Actor added to movie successfully.";
                } else if ("removeActorFromMovie".equals(action)) {
                    actors.removeActorFromMovie(movieId, intParam(req.getParameter("actorId")));
                    notice = "Actor removed from movie successfully.";
                }
            } catch (RuntimeException e) {
                notice = "Actor transaction failed. Check the actor and movie information.";
            }
        }
        if ("representative".equals(role) || "manager".equals(role)) {
            try {
                if ("addCustomer".equals(action)) {
                    customers.addCustomer(Integer.parseInt(req.getParameter("personId")), req.getParameter("lastName"), req.getParameter("firstName"), req.getParameter("address"), req.getParameter("city"), req.getParameter("state"), req.getParameter("zipCode"), req.getParameter("telephone"), req.getParameter("customerId"), req.getParameter("email"), req.getParameter("creditCardNumber"), Integer.parseInt(req.getParameter("rating")));

                    notice = "Customer added successfully.";

                } else if ("editCustomer".equals(action)) {

                    if (!"representative".equals(role)) {
                        notice = "Only customer representatives can edit customer information.";
                    } else {

                        String customerId = req.getParameter("customerId");

                        if (customers.getCustomer(customerId) == null) {
                            notice = "Customer not found.";
                        } else {
                            customers.editCustomer(customerId, req.getParameter("firstName"), req.getParameter("lastName"), req.getParameter("email"), req.getParameter("address"), req.getParameter("city"), req.getParameter("state"), req.getParameter("zipCode"), req.getParameter("telephone"), Integer.parseInt(req.getParameter("rating")), req.getParameter("creditCardNumber"));
                            notice = "Customer updated successfully.";
                        }
                    }
                } else if ("deleteCustomer".equals(action)) {

                    customers.deleteCustomer(req.getParameter("customerId"));

                    notice = "Customer deleted successfully.";
                }

            } catch (RuntimeException e) {
                notice = "Customer transaction failed. Check the customer information and existing rental records.";
            }
        }
        if ("representative".equals(role)) {
            try {
                if ("openAccount".equals(action)) {

                    accounts.openAccount(Integer.parseInt(req.getParameter("accountNo")), req.getParameter("customerId"), req.getParameter("accountType"), req.getParameter("dateOpened"));

                    notice = "Account opened successfully.";
                }

            } catch (RuntimeException e) {
                notice = "Unable to open account. Check the account information.";
            }
        }
        if ("manager".equals(role)) {
            try {
                if ("addEmployee".equals(action)) {

                    employees.addEmployee(Integer.parseInt(req.getParameter("personId")), req.getParameter("lastName"), req.getParameter("firstName"), req.getParameter("address"), req.getParameter("city"), req.getParameter("state"), req.getParameter("zipCode"), req.getParameter("telephone"), req.getParameter("ssn"), req.getParameter("startDate"), Integer.parseInt(req.getParameter("hourlyRate")), req.getParameter("employeeType"));

                    notice = "Employee added successfully.";

                } else if ("editEmployee".equals(action)) {

                    String ssn = req.getParameter("ssn");
                    boolean found = false;

                    for (model.Employee employee : employees.getEmployees()) {
                        if (employee.getSsn().equals(ssn)) {
                            found = true;
                        }
                    }

                    if (found) {
                        employees.editEmployee(ssn, Integer.parseInt(req.getParameter("hourlyRate")));
                        notice = "Employee updated successfully.";
                    } else {
                        notice = "Employee not found.";
                    }

                } else if ("deleteEmployee".equals(action)) {

                    employees.deleteEmployee(req.getParameter("ssn"));

                    notice = "Employee deleted successfully.";
                }

            } catch (RuntimeException e) {
                notice = "Employee transaction failed. Check the employee information and existing rental records.";
            }
        }
        if ("representative".equals(role) && "recordOrder".equals(action)) {

            try {

                int orderId = Integer.parseInt(req.getParameter("orderId"));
                int accountNo = Integer.parseInt(req.getParameter("accountNo"));
                int selectedMovieId = Integer.parseInt(req.getParameter("movieId"));
                String dateTime = req.getParameter("dateTime").replace("T", " ");

                Account account = accounts.getAccount(accountNo);

                if (account == null) {

                    notice = "Account not found.";

                } else {

                    notice = d.recordOrder(orderId, accountNo, account.getCustomerId(), selectedMovieId, "123-45-6789", dateTime);
                }

            } catch (RuntimeException e) {

                notice = "Unable to record order.";
            }
        }
        if ("customer".equals(role)) {

            Integer accountNo = (Integer) s.getAttribute("accountNo");
            String customerId = (String) s.getAttribute("customerId");

            try {

                if (accountNo == null || customerId == null) {

                    notice = "Please log in again.";

                } else if ("add".equals(action)) {

                    notice = d.addToQueue(movies.getMovie(movieId), accountNo, customerId);

                } else if ("remove".equals(action)) {

                    notice = d.remove(movieId, accountNo, customerId);

                } else if ("up".equals(action)) {

                    notice = d.move(movieId, -1, accountNo, customerId);

                } else if ("down".equals(action)) {

                    notice = d.move(movieId, 1, accountNo, customerId);

                } else if ("rent".equals(action)) {

                    notice = d.rent(movies.getMovie(movieId), accountNo, customerId);

                } else if ("return".equals(action)) {

                    notice = d.giveBack(Integer.parseInt(req.getParameter("orderId")), accountNo, customerId);

                } else if ("rateMovie".equals(action)) {

                    notice = d.rateMovie(accountNo, customerId, movieId, Integer.parseInt(req.getParameter("rating")));
                }

            } catch (RuntimeException e) {

                notice = "Transaction failed. Check the rental or queue information.";
            }
        }
        s.setAttribute("notice", notice);
        String view = req.getParameter("view");
        if (!allowed(role, view))view = initial(role);
        resp.sendRedirect(req.getContextPath()+"/app?view="+view);
    }
}

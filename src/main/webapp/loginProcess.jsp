<%@page import="com.example.dao.LoginDao"%>
<%
    String username = request.getParameter("username");

    String password = request.getParameter("password");
    if(LoginDao.login(username,password)){
        session.setAttribute("username",username);
        request.getRequestDispatcher("welcome.jsp").include(request,response);
    }
    else{
        out.print("Invalid User Try Again!.....");
        request.getRequestDispatcher("login.jsp").include(request,response);
    }

%>
<%
if(session.getAttribute("username")!=null){
    out.print("already log in....");
    request.getRequestDispatcher("welcome.jsp").include(request,response);
}else{
    out.print("Please login first");
    request.getRequestDispatcher("login.jsp").include(request, response);
}
%>
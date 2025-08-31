<%
session.invalidate();
out.print("Logout successfully....");
request.getRequestDispatcher("index.jsp").include(request,response);
out.print(" ");
%>
package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import util.DBConnection;

@WebServlet("/completeGoal")

public class completegoalservlet
extends HttpServlet{

protected void doGet(
HttpServletRequest request,
HttpServletResponse response)
throws IOException{

String id=
request.getParameter("id");

try{

Connection con=
DBConnection.getConnection();

PreparedStatement ps=
con.prepareStatement(
"update goals set status='Completed' where id=?"
);

ps.setInt(
1,
Integer.parseInt(id)
);

ps.executeUpdate();

response.sendRedirect(
"viewGoals.jsp"
);

}

catch(Exception e){
e.printStackTrace();
}

}

}
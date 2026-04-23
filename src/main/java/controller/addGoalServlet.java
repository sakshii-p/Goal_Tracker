package controller;
import java.io.*;
import java.sql.*;
import util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/addGoal")

public class addGoalServlet extends HttpServlet {

protected void doPost(
HttpServletRequest request,
HttpServletResponse response)

throws ServletException, IOException {

String title=
request.getParameter("title");

String category=
request.getParameter("category");

try{

Connection con=
DBConnection.getConnection();

PreparedStatement ps=
con.prepareStatement(
"insert into goals(title,category) values(?,?)"
);

ps.setString(1,title);
ps.setString(2,category);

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
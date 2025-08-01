<%
  response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
  if (session.getAttribute("uname") != null) {
%>

<%@page import="java.sql.*"%>
<%@page import="Digi.DoorStep_DB"%>
<jsp:useBean id="s" class="Digi.DoorStep_DB"/>
<jsp:getProperty name="s" property="conn"/>
<%@page import="java.sql.*"%>
<%@page import="Digi.DoorStep_DB"%>
<jsp:useBean id="s1" class="Digi.DoorStep_DB"/>
<jsp:getProperty name="s1" property="conn"/>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Invoice</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #f5f5f5;
        }

        .invoice-container {
            background: #fff;
            padding: 20px;
            margin: 50px auto;
            max-width: 800px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        .invoice-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #000;
            padding-bottom: 20px;
            margin-bottom: 20px;
        }

        .invoice-header h1 {
            margin: 0;
            font-size: 24px;
        }

        .invoice-header img {
            max-width: 100px;
        }

        .invoice-details,
        .payment-details {
            margin-bottom: 20px;
        }

        .invoice-details h3,
        .payment-details h3 {
            margin: 0 0 10px 0;
            font-size: 18px;
        }

        .invoice-details p,
        .payment-details p {
            margin: 0;
            font-size: 16px;
        }

        .invoice-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        .invoice-table th,
        .invoice-table td {
            padding: 10px;
            text-align: left;
            border: 1px solid #ddd;
        }

        .invoice-table th {
            background: #f4f4f4;
        }

        .total {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            margin-top: 20px;
            font-size: 18px;
        }

        .total .label {
            margin-right: 20px;
        }

        .download-btn {
            display: block;
            width: 100%;
            background: #007bff;
            color: #fff;
            border: none;
            padding: 10px;
            border-radius: 5px;
            font-size: 18px;
            cursor: pointer;
            text-align: center;
            margin-top: 20px;
        }

        .download-btn:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>
    <%            
int total=0;
int index=0;
int finall=0;
                String user = session.getAttribute("uname").toString();
                ResultSet rs1 = s.stm.executeQuery("SELECT * FROM users WHERE email='" + user + "'");
                if (rs1.next()) {
                    
                    int u_id = rs1.getInt("u_id");%>
    <div class="invoice-container" id="invoice">
        <div class="invoice-header">
            <h1>Invoice</h1>
            <img src="https://via.placeholder.com/100" alt="Company Logo">
        </div>

        <div class="company-details">
            <h3>Company Name: ABC Pvt Ltd.</h3>
        </div>

        <div class="invoice-details">
            <h3>Billing Details:</h3>
            <p>Name: <%=rs1.getString("name")%></p>
            <p>Address: <%=rs1.getString("address")%></p>
            <p>Email: </p>
            <p>Phone: <%=rs1.getString("phone")%></p>
            <p>Date: July 16, 2024</p>
        </div>

        <div class="payment-details">
            <h3>Payment Details:</h3>
            <p>Payment Method: Credit/Debit Card</p>
            <p>Transaction ID: 1346541530</p>
            <p>Payment Status: Completed</p>
        </div>

        <table class="invoice-table">
            <thead>
                <tr>
                    <th>Product</th>
                    
                    <th>Price</th>
                    <th>Charge</th>
                    <th>Total</th>
                </tr>
            </thead>
            <tbody>
                
            




<%
                    ResultSet rs2 = s1.stm.executeQuery("SELECT * FROM cart WHERE u_id='" + u_id + "'");
                        while(rs2.next()){     
                        int s_id = rs2.getInt("s_id");   
                        
                        ResultSet rs3=s.stm.executeQuery("SELECT * FROM services WHERE s_id='" + s_id + "'");
                        if(rs3.next()){
                            index=index+1;
                        
                            int cost=Integer.parseInt(rs3.getString("s_cost"));  
                            total=total+cost;
                                %><tr>
                    <td><%=rs3.getString("s_name")%>.00</td>
                    <td><%=cost%></td>
                    <td>150.00</td>
                    <td><%=cost+150%>.00</td>
                </tr><%
                        finall=cost+150+finall;

                        }
                                    // Logic to process payment here
                    // For example, you could mark the cart items as purchased
                    
                    // Clear the cart
                        java.util.Date Date = new java.util.Date();
                        String date=Date.toString();
                    
                    int z1 = s.stm.executeUpdate("insert into booking values(null,'"+u_id+"',null,'"+s_id+"','booked','"+date+"')");
                }
                    int z = s.stm.executeUpdate("DELETE FROM cart WHERE u_id='" + u_id + "'");
                    out.println("<script>alert('Payment Successful!'); </script>");
                } else {
                    out.println("<script>alert('Payment Failed!'); history.back();</script>");
                }
            %>
                        </tbody>
        </table>

        <div class="total">
            <div class="label">GST(8%)</div>
            <%float GST=finall/100f*8;%>
            <div><%=GST%></div>
        </div>
        <div class="total">
            <div class="label"><b>Total Amount:</b></div>
            <div><%=finall+GST%></div>
        </div>
         <div class="total">
            <div>&nbsp;&nbsp;(Inclusive of all Tax's)</div>
            
        </div>
<center><p><b>THANK YOU</b></p></center>
    </div>

    <a href="home.jsp" class="download-btn" >Done</a>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.4.0/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/0.4.1/html2canvas.min.js"></script>

</body>

<%
  } else {
    out.println("<script>alert('Your Session Expired. Please Re-logIn..!'); document.location='../../index.jsp';</script>");
  }
%>


       
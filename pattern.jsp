<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<html>
<head>
<title>Pattern Result</title>
<style>
body{
    font-family:Arial;
    background:#faf7f2;
}
.container{
    width:650px;
    margin:50px auto;
    background:#fff;
    padding:25px;
}
.box{
    border:1px solid #ccc;
    padding:15px;
    margin-bottom:20px;
}
</style>
</head>

<body>
<div class="container">

<%
int n = Integer.parseInt(request.getParameter("n1"));
int op = Integer.parseInt(request.getParameter("op"));
%>

<h2>Output</h2>
<div class="box">

<%
switch(op){

// 1️⃣ For Loop
case 1:
    for(int i=1;i<=n;i++)
        out.print(i+"<br>");
    break;

// 2️⃣ Even Series
case 2:
    for(int i=1;i<=n;i++)
        if(i%2==0) out.print(i+" ");
    break;

// 3️⃣ Odd Series
case 3:
    for(int i=1;i<=n;i++)
        if(i%2!=0) out.print(i+" ");
    break;

// 4️⃣ Square
case 4:
    out.print("Square = "+(n*n));
    break;

// 5️⃣ Cube
case 5:
    out.print("Cube = "+(n*n*n));
    break;

// 6️⃣ Factorial
case 6:
    int fact=1;
    for(int i=1;i<=n;i++) fact*=i;
    out.print("Factorial = "+fact);
    break;

// 7️⃣ Reverse Number
case 7:
    int rev=0,temp=n;
    while(temp>0){
        rev=rev*10+temp%10;
        temp/=10;
    }
    out.print("Reverse = "+rev);
    break;

// 8️⃣ Sum of Digits
case 8:
    int sum=0,x=n;
    while(x>0){
        sum+=x%10;
        x/=10;
    }
    out.print("Sum of Digits = "+sum);
    break;

// 9️⃣ Palindrome
case 9:
    int r=0,t=n;
    while(t>0){
        r=r*10+t%10;
        t/=10;
    }
    out.print(r==n ? "Palindrome Number" : "Not Palindrome");
    break;

// 🔟 Prime
case 10:
    boolean prime=true;
    if(n<=1) prime=false;
    for(int i=2;i<=n/2;i++){
        if(n%i==0){ prime=false; break; }
    }
    out.print(prime?"Prime Number":"Not Prime");
    break;

// 11️⃣ Fibonacci
case 11:
    int a=0,b=1;
    for(int i=1;i<=n;i++){
        out.print(a+" ");
        int c=a+b;
        a=b; b=c;
    }
    break;

// 12️⃣ Star Pattern
case 12:
    for(int i=1;i<=n;i++){
        for(int j=1;j<=i;j++)
            out.print("* ");
        out.print("<br>");
    }
    break;

// 13️⃣ Triangle Pattern
case 13:
    for(int i=1;i<=n;i++){
        for(int j=1;j<=i;j++)
            out.print(j+" ");
        out.print("<br>");
    }
    break;

// 14️⃣ Inverted Star
case 14:
    for(int i=n;i>=1;i--){
        for(int j=1;j<=i;j++)
            out.print("* ");
        out.print("<br>");
    }
    break;

// 15️⃣ Table
case 15:
    for(int i=1;i<=10;i++)
        out.print(n+" x "+i+" = "+(n*i)+"<br>");
    break;

// 16️⃣ Armstrong
case 16:
    int arm=0,tt=n;
    while(tt>0){
        int d=tt%10;
        arm+=d*d*d;
        tt/=10;
    }
    out.print(arm==n?"Armstrong Number":"Not Armstrong");
    break;

// 17️⃣ Max Digit
case 17:
    int max=0,m=n;
    while(m>0){
        int d=m%10;
        if(d>max) max=d;
        m/=10;
    }
    out.print("Max Digit = "+max);
    break;

// 18️⃣ Min Digit
case 18:
    int min=9,mi=n;
    while(mi>0){
        int d=mi%10;
        if(d<min) min=d;
        mi/=10;
    }
    out.print("Min Digit = "+min);
    break;

// 19️⃣ Count Digits
case 19:
    int count=0,cd=n;
    while(cd>0){ count++; cd/=10; }
    out.print("Total Digits = "+count);
    break;

// 20️⃣ Power
case 20:
    int pow=1;
    for(int i=1;i<=n;i++) pow*=2;
    out.print("2 Power "+n+" = "+pow);
    break;

// 21️⃣ Sum 1 to N
case 21:
    int s=0;
    for(int i=1;i<=n;i++) s+=i;
    out.print("Sum = "+s);
    break;

// 22️⃣ Even Count
case 22:
    int ec=0;
    for(int i=1;i<=n;i++) if(i%2==0) ec++;
    out.print("Even Count = "+ec);
    break;

// 23️⃣ Odd Count
case 23:
    int oc=0;
    for(int i=1;i<=n;i++) if(i%2!=0) oc++;
    out.print("Odd Count = "+oc);
    break;

// 24️⃣ Star Square
case 24:
    for(int i=1;i<=n;i++){
        for(int j=1;j<=n;j++)
            out.print("* ");
        out.print("<br>");
    }
    break;

// 25️⃣ Number Pattern
case 25:
    for(int i=1;i<=n;i++){
        for(int j=1;j<=i;j++)
            out.print(i+" ");
        out.print("<br>");
    }
    break;

default:
    out.print("Invalid Operation");
}
%>

</div>

<button onclick="history.back()">← Back</button>

</div>
</body>
</html>
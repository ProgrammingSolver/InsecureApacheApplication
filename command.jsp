
<%@ page import="java.io.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<html>
<head>
    <title>Command Injection Lab</title>
</head>
<body>
    <h1>Command Injection Demonstration</h1>

    <form method="GET">
        <label>Host:</label>
        <input type="text" name="host" value="127.0.0.1">
        <button type="submit">Run Ping</button>
    </form>

    <pre>
<%
    String host = request.getParameter("host");

    if (host != null && !host.isEmpty()) {
        try {
            ProcessBuilder builder = new ProcessBuilder(
                "cmd.exe",
                "/c",
                "ping -n 1 " + host
            );

            builder.redirectErrorStream(true);

            Process process = builder.start();

            BufferedReader reader = new BufferedReader(
                new InputStreamReader(process.getInputStream())
            );

            String line;

            while ((line = reader.readLine()) != null) {
                out.println(line);
            }

            process.waitFor();

        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
%>
    </pre>
</body>
</html>

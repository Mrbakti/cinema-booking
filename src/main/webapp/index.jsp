<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cinema Ticket Booking</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 30px auto;
            padding: 20px;
            background-color: #f5f5f5;
        }

        h1 {
            color: blue;
            font-size: x-large;
            text-align: center;
        }

        .form-group {
            margin: 15px 0;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }

        select {
            width: 100%;
            padding: 8px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .cinema-screen {
            background: linear-gradient(to bottom, #444, #666);
            color: white;
            text-align: center;
            padding: 10px;
            margin: 20px 0;
            border-radius: 50% 50% 0 0;
            font-size: 14px;
        }

        .seats-container {
            background: white;
            padding: 15px;
            border-radius: 8px;
            margin: 20px 0;
        }

        .seat-row {
            display: flex;
            gap: 5px;
            justify-content: center;
            margin-bottom: 8px;
        }

        .row-label {
            font-size: 12px;
            color: #666;
            margin-bottom: 5px;
        }

        .seat {
            position: relative;
        }

        .seat input[type="checkbox"] {
            position: absolute;
            opacity: 0;
        }

        .seat span {
            display: inline-block;
            width: 30px;
            height: 30px;
            background-color: #4CAF50;
            border: 1px solid #45a049;
            border-radius: 4px;
            text-align: center;
            line-height: 30px;
            color: white;
            font-size: 11px;
            cursor: pointer;
        }

        .seat input[type="checkbox"]:checked + span {
            background-color: #ff9800;
            border-color: #e68900;
        }

        .seat input[type="checkbox"]:disabled + span {
            background-color: #ccc;
            border-color: #999;
            cursor: not-allowed;
        }

        .legend {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin: 15px 0;
            font-size: 12px;
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .legend-box {
            width: 20px;
            height: 20px;
            border-radius: 3px;
        }

        .btn-book {
            width: 100%;
            padding: 12px;
            background-color: #2196F3;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 18px;
            cursor: pointer;
            margin-top: 20px;
        }

        .btn-book:hover {
            background-color: #0b7dda;
        }

        .error-message {
            background: #f44336;
            color: white;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 15px;
            text-align: center;
        }
    </style>
</head>
<body>
    <h1>Cinema Ticket Booking</h1>

    <%
        String error = request.getParameter("error");
        if (error != null) {
            String errorMsg = "";
            if (error.equals("movie")) errorMsg = "Please select a movie!";
            else if (error.equals("cinema")) errorMsg = "Please select a cinema!";
            else if (error.equals("seats")) errorMsg = "Please select at least one seat!";
    %>
        <div class="error-message"><%= errorMsg %></div>
    <% } %>

    <form method="post" action="booking" onsubmit="return validateForm()">
        <div class="form-group">
            <label for="movies">Choose a movie:</label>
            <select name="movies" id="movies" required>
                <option value="">-- Select Movie --</option>
                <option value="Spider-man">Spider-man</option>
                <option value="Batman">Batman</option>
                <option value="Superman">Superman</option>
            </select>
        </div>

        <div class="form-group">
            <label for="cinemas">Choose a cinema:</label>
            <select name="cinemas" id="cinemas" required>
                <option value="">-- Select Cinema --</option>
                <option value="Chaplin">Chaplin</option>
                <option value="Cinemax">Cinemax</option>
                <option value="Kinopark">Kinopark</option>
            </select>
        </div>

        <div class="cinema-screen">ЭКРАН / SCREEN</div>

        <div class="seats-container">
            <div class="row-label">Row 1</div>
            <div class="seat-row">
                <label class="seat"><input type="checkbox" name="seat" value="1-1"><span>1</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="1-2"><span>2</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="1-3"><span>3</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="1-4"><span>4</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="1-5" disabled><span>5</span></label>
            </div>

            <div class="row-label">Row 2</div>
            <div class="seat-row">
                <label class="seat"><input type="checkbox" name="seat" value="2-1"><span>1</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="2-2"><span>2</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="2-3" disabled><span>3</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="2-4"><span>4</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="2-5"><span>5</span></label>
            </div>

            <div class="row-label">Row 3</div>
            <div class="seat-row">
                <label class="seat"><input type="checkbox" name="seat" value="3-1"><span>1</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="3-2"><span>2</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="3-3"><span>3</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="3-4"><span>4</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="3-5"><span>5</span></label>
            </div>

            <div class="row-label">Row 4</div>
            <div class="seat-row">
                <label class="seat"><input type="checkbox" name="seat" value="4-1"><span>1</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="4-2"><span>2</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="4-3"><span>3</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="4-4" disabled><span>4</span></label>
                <label class="seat"><input type="checkbox" name="seat" value="4-5"><span>5</span></label>
            </div>
        </div>

        <div class="legend">
            <div class="legend-item">
                <div class="legend-box" style="background: #4CAF50;"></div>
                <span>Available</span>
            </div>
            <div class="legend-item">
                <div class="legend-box" style="background: #ff9800;"></div>
                <span>Selected</span>
            </div>
            <div class="legend-item">
                <div class="legend-box" style="background: #ccc;"></div>
                <span>Occupied</span>
            </div>
        </div>

        <button type="submit" class="btn-book">BOOK TICKETS</button>
    </form>

    <script>
        function validateForm() {
            const movie = document.getElementById('movies').value;
            const cinema = document.getElementById('cinemas').value;
            const selectedSeats = document.querySelectorAll('input[name="seat"]:checked');

            if (!movie) {
                alert('Please select a movie!');
                return false;
            }

            if (!cinema) {
                alert('Please select a cinema!');
                return false;
            }

            if (selectedSeats.length === 0) {
                alert('Please select at least one seat!');
                return false;
            }

            return true;
        }
    </script>
</body>
</html>

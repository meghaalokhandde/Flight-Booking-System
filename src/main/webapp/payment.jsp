<%@ page import="com.ruchi.util.HtmlUtil,java.util.Map,java.net.URLEncoder,java.nio.charset.StandardCharsets" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Map<String, Object> pending = (Map<String, Object>) session.getAttribute("pendingBooking");
    if (pending == null) {
        response.sendRedirect(request.getContextPath() + "/bookflightServlet");
        return;
    }
    double totalAmount = ((Number) pending.get("totalAmount")).doubleValue();
    double unitPrice = ((Number) pending.get("unitPrice")).doubleValue();
    int seats = ((Number) pending.get("seats")).intValue();
    String defaultMethod = pending.get("paymentMethod") != null ? pending.get("paymentMethod").toString() : "UPI";
    String amountStr = String.format("%.2f", totalAmount);
    String upiUri = "upi://pay?pa=flightbooking@upi&pn=FlightBookingSystem&am=" + amountStr + "&cu=INR&tn=TicketPayment";
    String qrUrl = "https://api.qrserver.com/v1/create-qr-code/?size=200x200&data="
            + URLEncoder.encode(upiUri, StandardCharsets.UTF_8.name());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment Checkout - Flight Booking System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-sunset">
<div class="topnav">
    <a class="brand" href="customersection.jsp">&#9992; Flight Booking</a>
    <div class="links">
        <span class="user-badge"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
        <a href="customersection.jsp">Home</a>
        <a href="SearchFlightServlet">Search</a>
        <a class="active" href="bookflightServlet">Book Ticket</a>
        <a href="MyBookingsServlet">My Bookings</a>
        <a href="TransactionsServlet">Transactions</a>
        <a class="logout" href="LogoutServlet">Logout</a>
    </div>
</div>

<!-- Processing overlay -->
<div id="payOverlay" class="pay-overlay" style="display:none;">
    <div class="pay-overlay-box">
        <div class="plane-fly">&#9992;</div>
        <div class="spinner"></div>
        <h3>Processing Payment...</h3>
        <p style="color:#475569; font-size:14px;">Please wait while we verify your payment and confirm your seat.</p>
    </div>
</div>

<div class="container">
    <div class="checkout-grid">
        <!-- Left: Payment Form -->
        <div class="card">
            <h2>Complete Payment</h2>
            <p class="subtitle">Step 2 of 2: Demo checkout &mdash; no real money will be charged.</p>

            <% String error = (String) request.getAttribute("error");
                if (error != null) { %>
            <div class="alert alert-error"><%= HtmlUtil.esc(error) %></div>
            <% } %>

            <div class="pay-tabs">
                <button type="button" class="pay-tab" data-method="UPI" onclick="switchTab('UPI')">UPI / QR Code</button>
                <button type="button" class="pay-tab" data-method="Credit Card" onclick="switchTab('Credit Card')">Credit Card</button>
                <button type="button" class="pay-tab" data-method="Debit Card" onclick="switchTab('Debit Card')">Debit Card</button>
                <button type="button" class="pay-tab" data-method="Net Banking" onclick="switchTab('Net Banking')">Net Banking</button>
            </div>

            <form id="paymentForm" action="ConfirmPaymentServlet" method="post" onsubmit="return startProcessing(event)">
                <input type="hidden" id="paymentMethodInput" name="paymentMethod" value="<%= HtmlUtil.esc(defaultMethod) %>">

                <!-- UPI Panel -->
                <div id="panel-UPI" class="pay-panel">
                    <div class="qr-box">
                        <img src="<%= qrUrl %>" alt="UPI QR Code" width="190" height="190">
                        <div class="qr-meta">
                            <strong>Scan &amp; Pay &#8377;<%= amountStr %></strong>
                            <span>Use GPay / PhonePe / Paytm (Demo QR)</span>
                            <span class="timer-pill">Expires in <strong id="qrTimer">05:00</strong></span>
                        </div>
                    </div>

                    <div class="form-group" style="margin-top:16px;">
                        <label for="upiId">Or Enter UPI ID</label>
                        <input type="text" id="upiId" name="upiId" placeholder="e.g. megha@okaxis">
                    </div>

                    <label class="checkbox-row">
                        <input type="checkbox" id="paidViaQr" name="paidViaQr">
                        <span>I have completed the payment by scanning the QR code (Demo)</span>
                    </label>
                </div>

                <!-- Card Panel -->
                <div id="panel-Card" class="pay-panel" style="display:none;">
                    <div class="virtual-card">
                        <div class="vc-top">
                            <span id="vcType">CREDIT CARD</span>
                            <span class="vc-chip"></span>
                        </div>
                        <div class="vc-number" id="vcNumber">&bull;&bull;&bull;&bull; &bull;&bull;&bull;&bull; &bull;&bull;&bull;&bull; &bull;&bull;&bull;&bull;</div>
                        <div class="vc-bottom">
                            <div>
                                <small>CARD HOLDER</small>
                                <div id="vcName">YOUR NAME</div>
                            </div>
                            <div>
                                <small>EXPIRES</small>
                                <div id="vcExpiry">MM/YY</div>
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="cardName">Cardholder Name</label>
                        <input type="text" id="cardName" name="cardName" placeholder="Name on card" oninput="updateVirtualCard()">
                    </div>
                    <div class="form-group">
                        <label for="cardNumber">Card Number (16 digits)</label>
                        <input type="text" id="cardNumber" name="cardNumber" maxlength="19" placeholder="4532 1111 2222 4242" oninput="formatCardNumber(this)">
                    </div>
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="expiry">Expiry (MM/YY)</label>
                            <input type="text" id="expiry" name="expiry" maxlength="5" placeholder="08/29" oninput="formatExpiry(this)">
                        </div>
                        <div class="form-group">
                            <label for="cvv">CVV</label>
                            <input type="password" id="cvv" name="cvv" maxlength="4" placeholder="123">
                        </div>
                    </div>
                </div>

                <!-- Net Banking Panel -->
                <div id="panel-NetBanking" class="pay-panel" style="display:none;">
                    <div class="form-group">
                        <label for="bankName">Select Your Bank</label>
                        <select id="bankName" name="bankName">
                            <option value="">-- Choose Bank --</option>
                            <option value="State Bank of India">State Bank of India (SBI)</option>
                            <option value="HDFC Bank">HDFC Bank</option>
                            <option value="ICICI Bank">ICICI Bank</option>
                            <option value="Axis Bank">Axis Bank</option>
                            <option value="Kotak Mahindra Bank">Kotak Mahindra Bank</option>
                        </select>
                    </div>
                    <label class="checkbox-row">
                        <input type="checkbox" id="bankVerified" name="bankVerified">
                        <span>Authorize payment of &#8377;<%= amountStr %> via Net Banking (Demo)</span>
                    </label>
                </div>

                <div class="btn-row" style="margin-top: 22px;">
                    <button type="submit" class="btn btn-success btn-block">Pay &#8377;<%= amountStr %> &amp; Confirm Ticket</button>
                </div>
                <p class="text-center mt-16" style="font-size:13px;">
                    <a href="bookflightServlet?fid=<%= pending.get("fid") %>" style="color:#475569;">&larr; Change flight or seats</a>
                </p>
            </form>
        </div>

        <!-- Right: Fare Summary -->
        <div class="card summary-card">
            <h3>Booking Summary</h3>
            <div class="summary-row"><span>Flight</span><strong><%= HtmlUtil.esc(pending.get("fname")) %></strong></div>
            <div class="summary-row"><span>Route</span><strong><%= HtmlUtil.esc(pending.get("depart")) %> &rarr; <%= HtmlUtil.esc(pending.get("dest")) %></strong></div>
            <div class="summary-row"><span>Date</span><strong><%= HtmlUtil.esc(pending.get("ddate")) %></strong></div>
            <div class="summary-row"><span>Time</span><strong><%= HtmlUtil.esc(pending.get("dtime")) %></strong></div>
            <div class="summary-row"><span>Passenger</span><strong><%= HtmlUtil.esc(pending.get("passengerName")) %></strong></div>
            <div class="summary-row"><span>Seats</span><strong><%= seats %> &times; &#8377;<%= String.format("%.2f", unitPrice) %></strong></div>
            <hr style="border:none; border-top:1px dashed #cbd5e1; margin:16px 0;">
            <div class="summary-row summary-total">
                <span>Total Payable</span>
                <strong>&#8377;<%= amountStr %></strong>
            </div>
            <div class="demo-box" style="margin-top:18px;">
                We never store full card numbers or CVV. Only masked payment info is saved to your transaction history.
            </div>
        </div>
    </div>
</div>

<script>
    function switchTab(method) {
        document.getElementById('paymentMethodInput').value = method;
        document.querySelectorAll('.pay-tab').forEach(function(btn) {
            btn.classList.toggle('active', btn.getAttribute('data-method') === method);
        });
        document.getElementById('panel-UPI').style.display = (method === 'UPI') ? 'block' : 'none';
        document.getElementById('panel-Card').style.display =
            (method === 'Credit Card' || method === 'Debit Card') ? 'block' : 'none';
        document.getElementById('panel-NetBanking').style.display = (method === 'Net Banking') ? 'block' : 'none';
        if (method === 'Credit Card' || method === 'Debit Card') {
            document.getElementById('vcType').textContent = method.toUpperCase();
        }
    }

    function formatCardNumber(input) {
        var digits = input.value.replace(/\D/g, '').substring(0, 16);
        var groups = digits.match(/.{1,4}/g);
        input.value = groups ? groups.join(' ') : '';
        updateVirtualCard();
    }

    function formatExpiry(input) {
        var digits = input.value.replace(/\D/g, '').substring(0, 4);
        if (digits.length >= 3) {
            input.value = digits.substring(0, 2) + '/' + digits.substring(2);
        } else {
            input.value = digits;
        }
        updateVirtualCard();
    }

    function updateVirtualCard() {
        var num = document.getElementById('cardNumber').value.trim();
        var name = document.getElementById('cardName').value.trim();
        var exp = document.getElementById('expiry').value.trim();
        document.getElementById('vcNumber').textContent = num || '•••• •••• •••• ••••';
        document.getElementById('vcName').textContent = name ? name.toUpperCase() : 'YOUR NAME';
        document.getElementById('vcExpiry').textContent = exp || 'MM/YY';
    }

    function startProcessing(e) {
        e.preventDefault();
        var overlay = document.getElementById('payOverlay');
        overlay.style.display = 'flex';
        var form = document.getElementById('paymentForm');
        setTimeout(function() {
            form.submit();
        }, 1500);
        return false;
    }

    // 5-minute UPI countdown timer
    var timeLeft = 300;
    setInterval(function() {
        if (timeLeft <= 0) return;
        timeLeft--;
        var m = String(Math.floor(timeLeft / 60)).padStart(2, '0');
        var s = String(timeLeft % 60).padStart(2, '0');
        var el = document.getElementById('qrTimer');
        if (el) el.textContent = m + ':' + s;
    }, 1000);

    switchTab('<%= HtmlUtil.esc(defaultMethod) %>');
</script>
</body>
</html>
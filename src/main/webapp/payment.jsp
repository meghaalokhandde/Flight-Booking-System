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
    String upiUri = "upi://pay?pa=skyroute@upi&pn=SkyRoute&am=" + amountStr + "&cu=INR&tn=TicketPayment";
    String qrUrl = "https://api.qrserver.com/v1/create-qr-code/?size=200x200&data="
            + URLEncoder.encode(upiUri, StandardCharsets.UTF_8.name());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment - SkyRoute</title>
    <link rel="stylesheet" href="css/style.css?v=4">
</head>
<body>
<div class="nav-shell">
    <nav class="navbar">
        <a class="brand" href="customersection.jsp"><span class="brand-mark">&#9992;</span> SkyRoute</a>
        <div class="nav-links">
            <a href="customersection.jsp">Home</a>
            <a href="SearchFlightServlet">Search</a>
            <a class="active" href="bookflightServlet">Book</a>
            <a href="MyBookingsServlet">My Trips</a>
            <a href="TransactionsServlet">Transactions</a>
        </div>
        <div class="nav-actions">
            <span class="nav-user"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
            <a href="LogoutServlet" class="btn btn-ghost-danger btn-sm">Logout</a>
        </div>
        <button type="button" class="nav-toggle" onclick="toggleNavMenu()" aria-label="Menu">&#9776;</button>
    </nav>
    <div id="navDrawer" class="nav-drawer">
        <a href="customersection.jsp">Home</a>
        <a href="SearchFlightServlet">Search Flights</a>
        <a class="active" href="bookflightServlet">Book Ticket</a>
        <a href="MyBookingsServlet">My Trips</a>
        <a href="TransactionsServlet">Transactions</a>
        <a class="logout-link" href="LogoutServlet">Logout</a>
    </div>
</div>

<div id="payOverlay" class="pay-overlay" style="display:none;">
    <div class="pay-overlay-box">
        <div class="plane-fly">&#9992;</div>
        <div class="spinner"></div>
        <h3>Processing Payment...</h3>
        <p class="muted" style="font-size:14px;">Verifying payment &amp; locking your seat.</p>
    </div>
</div>

<main class="page-wrap">
    <div class="stepper reveal">
        <div class="step done"><div class="step-dot">1</div><span>Search</span></div>
        <div class="step-line done"></div>
        <div class="step done"><div class="step-dot">2</div><span>Choose Flight</span></div>
        <div class="step-line done"></div>
        <div class="step done"><div class="step-dot">3</div><span>Details</span></div>
        <div class="step-line done"></div>
        <div class="step active"><div class="step-dot">4</div><span>Payment</span></div>
        <div class="step-line"></div>
        <div class="step"><div class="step-dot">5</div><span>Ticket</span></div>
    </div>

    <div class="checkout-grid">
        <div class="panel reveal">
            <h2>Complete Payment</h2>
            <p class="muted" style="font-size:14px; margin-bottom:20px;">Demo checkout &mdash; no real money will be charged.</p>

            <% String error = (String) request.getAttribute("error");
                if (error != null) { %>
            <div class="alert alert-error"><%= HtmlUtil.esc(error) %></div>
            <% } %>

            <div class="pay-tabs">
                <button type="button" class="pay-tab" data-method="UPI" onclick="switchTab('UPI')">UPI / QR</button>
                <button type="button" class="pay-tab" data-method="Credit Card" onclick="switchTab('Credit Card')">Credit Card</button>
                <button type="button" class="pay-tab" data-method="Debit Card" onclick="switchTab('Debit Card')">Debit Card</button>
                <button type="button" class="pay-tab" data-method="Net Banking" onclick="switchTab('Net Banking')">Net Banking</button>
            </div>

            <form id="paymentForm" action="ConfirmPaymentServlet" method="post" onsubmit="return startProcessing(event)">
                <input type="hidden" id="paymentMethodInput" name="paymentMethod" value="<%= HtmlUtil.esc(defaultMethod) %>">

                <div id="panel-UPI" class="pay-panel">
                    <div class="qr-box">
                        <img src="<%= qrUrl %>" alt="UPI QR Code" width="180" height="180">
                        <div class="qr-meta">
                            <strong>Scan &amp; Pay &#8377;<%= amountStr %></strong>
                            <span class="muted">GPay / PhonePe / Paytm (Demo)</span>
                            <span class="timer-pill">Expires in <strong id="qrTimer">05:00</strong></span>
                        </div>
                    </div>
                    <div class="form-group mt-16">
                        <label class="form-label" for="upiId">Or Enter UPI ID</label>
                        <input type="text" id="upiId" name="upiId" placeholder="e.g. megha@okaxis">
                    </div>
                    <label class="checkbox-row">
                        <input type="checkbox" id="paidViaQr" name="paidViaQr">
                        <span>I scanned the QR code &amp; completed payment (Demo)</span>
                    </label>
                </div>

                <div id="panel-Card" class="pay-panel" style="display:none;">
                    <div class="virtual-card">
                        <div class="vc-top"><span id="vcType">CREDIT CARD</span><span class="vc-chip"></span></div>
                        <div class="vc-number" id="vcNumber">&bull;&bull;&bull;&bull; &bull;&bull;&bull;&bull; &bull;&bull;&bull;&bull; &bull;&bull;&bull;&bull;</div>
                        <div class="vc-bottom">
                            <div><small>CARD HOLDER</small><div id="vcName">YOUR NAME</div></div>
                            <div><small>EXPIRES</small><div id="vcExpiry">MM/YY</div></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="cardName">Cardholder Name</label>
                        <input type="text" id="cardName" name="cardName" placeholder="Name on card" oninput="updateVirtualCard()">
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="cardNumber">Card Number (16 digits)</label>
                        <input type="text" id="cardNumber" name="cardNumber" maxlength="19" placeholder="4532 1111 2222 4242" oninput="formatCardNumber(this)">
                    </div>
                    <div class="form-grid">
                        <div class="form-group">
                            <label class="form-label" for="expiry">Expiry (MM/YY)</label>
                            <input type="text" id="expiry" name="expiry" maxlength="5" placeholder="08/29" oninput="formatExpiry(this)">
                        </div>
                        <div class="form-group">
                            <label class="form-label" for="cvv">CVV</label>
                            <input type="password" id="cvv" name="cvv" maxlength="4" placeholder="123">
                        </div>
                    </div>
                </div>

                <div id="panel-NetBanking" class="pay-panel" style="display:none;">
                    <div class="form-group">
                        <label class="form-label" for="bankName">Select Bank</label>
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
                        <span>Authorize payment of &#8377;<%= amountStr %> (Demo)</span>
                    </label>
                </div>

                <button type="submit" class="btn btn-teal btn-block mt-24">Pay &#8377;<%= amountStr %> &amp; Confirm Ticket</button>
            </form>
        </div>

        <aside class="panel reveal reveal-d1">
            <h3>Booking Summary</h3>
            <div class="summary-row"><span>Flight</span><strong><%= HtmlUtil.esc(pending.get("fname")) %></strong></div>
            <div class="summary-row"><span>Route</span><strong><%= HtmlUtil.esc(pending.get("depart")) %> &rarr; <%= HtmlUtil.esc(pending.get("dest")) %></strong></div>
            <div class="summary-row"><span>Date</span><strong><%= HtmlUtil.esc(pending.get("ddate")) %></strong></div>
            <div class="summary-row"><span>Time</span><strong><%= HtmlUtil.esc(pending.get("dtime")) %></strong></div>
            <div class="summary-row"><span>Passenger</span><strong><%= HtmlUtil.esc(pending.get("passengerName")) %></strong></div>
            <div class="summary-row"><span>Seats</span><strong><%= seats %> &times; &#8377;<%= String.format("%.2f", unitPrice) %></strong></div>
            <hr style="border:none; border-top:1.5px dashed #e2e8f0; margin:14px 0;">
            <div class="summary-row summary-total">
                <span>Total Payable</span>
                <strong>&#8377;<%= amountStr %></strong>
            </div>
            <div class="demo-box mt-16">Full card numbers &amp; CVV are never stored &mdash; only masked payment info is saved.</div>
        </aside>
    </div>
</main>

<script src="js/app.js?v=4"></script>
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
        input.value = digits.length >= 3 ? digits.substring(0, 2) + '/' + digits.substring(2) : digits;
        updateVirtualCard();
    }
    function updateVirtualCard() {
        document.getElementById('vcNumber').textContent = document.getElementById('cardNumber').value.trim() || '•••• •••• •••• ••••';
        document.getElementById('vcName').textContent = (document.getElementById('cardName').value.trim() || 'YOUR NAME').toUpperCase();
        document.getElementById('vcExpiry').textContent = document.getElementById('expiry').value.trim() || 'MM/YY';
    }
    function startProcessing(e) {
        e.preventDefault();
        document.getElementById('payOverlay').style.display = 'flex';
        setTimeout(function() { document.getElementById('paymentForm').submit(); }, 1400);
        return false;
    }
    var timeLeft = 300;
    setInterval(function() {
        if (timeLeft <= 0) return;
        timeLeft--;
        var el = document.getElementById('qrTimer');
        if (el) el.textContent = String(Math.floor(timeLeft / 60)).padStart(2, '0') + ':' + String(timeLeft % 60).padStart(2, '0');
    }, 1000);
    switchTab('<%= HtmlUtil.esc(defaultMethod) %>');
</script>
</body>
</html>
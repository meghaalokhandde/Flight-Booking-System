<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SkyRoute - Book Flights Easily</title>
    <link rel="stylesheet" href="css/style.css?v=4">
</head>
<body>
<div class="nav-shell">
    <nav class="navbar">
        <a class="brand" href="index.jsp">
            <span class="brand-mark">&#9992;</span> SkyRoute
        </a>
        <div class="nav-links">
            <a class="active" href="index.jsp">Home</a>
            <a href="SearchFlightServlet">Flights</a>
            <a href="customerlogin.jsp">Customer</a>
            <a href="adminlogin.jsp">Admin</a>
        </div>
        <div class="nav-actions">
            <a href="customerregister.jsp" class="btn btn-outline btn-sm">Sign Up</a>
            <a href="customerlogin.jsp" class="btn btn-dark btn-sm">Log In</a>
        </div>
        <button type="button" class="nav-toggle" onclick="toggleNavMenu()" aria-label="Menu">&#9776;</button>
    </nav>
    <div id="navDrawer" class="nav-drawer">
        <a class="active" href="index.jsp">Home</a>
        <a href="SearchFlightServlet">Flights</a>
        <a href="customerlogin.jsp">Customer Login</a>
        <a href="customerregister.jsp">Customer Sign Up</a>
        <a href="adminlogin.jsp">Admin Login</a>
        <a href="adminregister.jsp">Admin Register</a>
    </div>
</div>

<main class="page-wrap">
    <!-- Hero Section -->
    <section class="hero reveal">
        <div>
            <div class="hero-eyebrow">&#9992; Smart Domestic Flight Booking</div>
            <h1 class="hero-title">Book Flights Easily, <span>Travel Smarter</span></h1>
            <p class="hero-copy">Compare routes across India, pick your seats, pay with UPI QR or card, and get an instant printable boarding pass.</p>
            <div class="btn-row">
                <a href="customerlogin.jsp" class="btn btn-gradient">Book a Flight &rarr;</a>
                <a href="adminlogin.jsp" class="btn btn-outline">Admin Console</a>
            </div>
        </div>

        <div class="hero-plane-wrap">
            <svg class="hero-plane-svg" viewBox="0 0 220 220" fill="none" xmlns="http://www.w3.org/2000/svg">
                <defs>
                    <linearGradient id="jetBody" x1="110" y1="15" x2="110" y2="205" gradientUnits="userSpaceOnUse">
                        <stop offset="0%" stop-color="#ffffff"/>
                        <stop offset="100%" stop-color="#cbd5e1"/>
                    </linearGradient>
                    <linearGradient id="jetWing" x1="20" y1="110" x2="200" y2="110" gradientUnits="userSpaceOnUse">
                        <stop offset="0%" stop-color="#0d9488"/>
                        <stop offset="50%" stop-color="#2563eb"/>
                        <stop offset="100%" stop-color="#7c3aed"/>
                    </linearGradient>
                </defs>
                <path d="M110 18C121 18 126 42 126 70V176L146 196V206L110 194L74 206V196L94 176V70C94 42 99 18 110 18Z" fill="url(#jetBody)" stroke="#94a3b8" stroke-width="1.5"/>
                <path d="M94 84L18 134V146L94 122V84Z" fill="url(#jetWing)" opacity="0.92"/>
                <path d="M126 84L202 134V146L126 122V84Z" fill="url(#jetWing)" opacity="0.92"/>
                <rect x="64" y="114" width="12" height="24" rx="6" fill="#334155"/>
                <rect x="144" y="114" width="12" height="24" rx="6" fill="#334155"/>
                <path d="M101 44C104 38 116 38 119 44L117 52H103L101 44Z" fill="#0f172a"/>
            </svg>
        </div>

        <div class="stat-stack">
            <div class="stat-pill"><strong>24+</strong><span>Daily Flights</span></div>
            <div class="stat-pill"><strong>10+</strong><span>Major Cities</span></div>
            <div class="stat-pill"><strong>Instant</strong><span>Refund Tracking</span></div>
        </div>
    </section>

    <!-- Wide Quick Search Bar -->
    <form class="search-bar-card" action="SearchFlightServlet" method="get">
        <div class="search-bar-grid simple">
            <div class="field-pill">
                <label for="idxFrom">From</label>
                <input type="text" id="idxFrom" name="depart" placeholder="Delhi">
            </div>
            <button type="button" class="swap-btn" onclick="swapCities('idxFrom','idxTo',this)" title="Swap">&#8644;</button>
            <div class="field-pill">
                <label for="idxTo">To</label>
                <input type="text" id="idxTo" name="dest" placeholder="Mumbai">
            </div>
            <div class="field-pill">
                <label for="idxDate">Departure Date</label>
                <input type="date" id="idxDate" name="ddate">
            </div>
            <button type="submit" class="btn btn-teal">Search Flights</button>
        </div>
    </form>

    <!-- Portal Cards -->
    <section class="portal-grid reveal reveal-d2">
        <div class="portal-card">
            <div class="icon-chip">&#128100;</div>
            <h3 style="margin-bottom:0;">Customer Portal</h3>
            <p class="muted mb-0" style="font-size:14px;">Search flights, compare fares, pay via UPI QR or card, and cancel bookings with automatic refunds.</p>
            <div class="btn-row mt-12">
                <a href="customerlogin.jsp" class="btn btn-teal">Customer Login</a>
                <a href="customerregister.jsp" class="btn btn-outline">Create Account</a>
            </div>
        </div>

        <div class="portal-card admin">
            <div class="icon-chip admin">&#128737;</div>
            <h3 style="margin-bottom:0;">Admin Portal</h3>
            <p class="muted mb-0" style="font-size:14px;">Manage flight schedules, monitor customer bookings, delete flights, and audit every transaction.</p>
            <div class="btn-row mt-12">
                <a href="adminlogin.jsp" class="btn btn-dark">Admin Login</a>
                <a href="adminregister.jsp" class="btn btn-outline">Admin Register</a>
            </div>
        </div>
    </section>
</main>

<script src="js/app.js?v=4"></script>
</body>
</html>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CSMS - Cyberpunk Portfolio Edition</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>

/* ================= GLOBAL ================= */
html { scroll-behavior: smooth; }

body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(-45deg,#0f2027,#1a2a38,#0d1b22,#203a43);
    background-size: 400% 400%;
    animation: bgMove 18s ease infinite;
    color: white;
    overflow-x: hidden;
    padding-top: 80px;
}

@keyframes bgMove {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

/* ================= FLOATING NEON CIRCLES ================= */
.circle {
    position: fixed;
    border-radius: 50%;
    background: rgba(0,255,255,0.12);
    filter: blur(30px);
    animation: float 10s infinite ease-in-out;
    z-index: 0;
}

.circle:nth-child(1){
    width: 300px;
    height: 300px;
    top: 10%;
    left: 5%;
}

.circle:nth-child(2){
    width: 200px;
    height: 200px;
    bottom: 15%;
    right: 10%;
    animation-duration: 14s;
}

@keyframes float {
    0% { transform: translateY(0); }
    50% { transform: translateY(-40px); }
    100% { transform: translateY(0); }
}

/* ================= NAVBAR ================= */
.custom-navbar {
    background: rgba(0,0,0,0.6);
    backdrop-filter: blur(10px);
}

.navbar-brand {
    font-weight: 700;
    font-size: 24px;
    background: linear-gradient(90deg,#00f5ff,#00ff9f,#ff00ff,#00f5ff);
    background-size: 300%;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: logoMove 6s linear infinite;
}

@keyframes logoMove {
    0% { background-position: 0%; }
    100% { background-position: 300%; }
}

.nav-link {
    color: white !important;
}

/* ================= SECTION ================= */
.section {
    padding: 90px 0;
    position: relative;
    z-index: 1;
}

.section-divider {
    width: 80px;
    height: 4px;
    background: linear-gradient(90deg,#00f5ff,#ff00ff,#00ff9f);
    margin: 20px auto 40px;
    border-radius: 10px;
}

/* ================= HERO ================= */
.hero {
    text-align: center;
}

.hero h1 {
    font-size: 55px;
    font-weight: 700;
    text-transform: uppercase;
    background: linear-gradient(90deg,#00f5ff,#00ff9f,#ff00ff,#00f5ff);
    background-size: 300%;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: textMove 6s linear infinite;
}

@keyframes textMove {
    0% { background-position: 0%; }
    100% { background-position: 300%; }
}

.btn-custom {
    background: linear-gradient(90deg,#00f5ff,#00ff9f);
    border: none;
    font-weight: 600;
    transition: 0.4s;
}

.btn-custom:hover {
    transform: scale(1.1);
    box-shadow: 0 0 25px #00ff9f;
}

/* ================= GLASS CARDS ================= */
.glass-card {
    background: rgba(255,255,255,0.06);
    backdrop-filter: blur(15px);
    border-radius: 20px;
    padding: 25px;
    height: 100%;
    transition: 0.4s;
    animation: cardPulse 6s infinite ease-in-out;
}

@keyframes cardPulse {
    0% { box-shadow: 0 0 5px rgba(0,255,255,0.2); }
    50% { box-shadow: 0 0 30px rgba(0,255,255,0.7); }
    100% { box-shadow: 0 0 5px rgba(0,255,255,0.2); }
}

.glass-card:hover {
    transform: translateY(-10px);
}

.service-img {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 15px;
    margin-bottom: 15px;
}

/* ================= STATS ================= */
.stats h3 {
    font-size: 32px;
    font-weight: bold;
    color: #00ff9f;
    text-shadow: 0 0 10px #00ff9f;
}

/* ================= RATING ================= */
.rating-stars i {
    font-size: 32px;
    color: gold;
    animation: blink 2s infinite;
}

.rating-stars i:nth-child(1){animation-delay:0s;}
.rating-stars i:nth-child(2){animation-delay:0.3s;}
.rating-stars i:nth-child(3){animation-delay:0.6s;}
.rating-stars i:nth-child(4){animation-delay:0.9s;}
.rating-stars i:nth-child(5){animation-delay:1.2s;}

@keyframes blink {
    0%,100%{opacity:1;}
    50%{opacity:0.4;}
}

/* ================= FOOTER ================= */
/* ================= CYBER FOOTER ================= */
/* ================= CYBER FOOTER ================= */

.cyber-footer {
    background: rgba(0,0,0,0.9);
    padding: 50px 0;
    position: relative;
    overflow: hidden;
}

/* Neon Top Line */
.neon-line {
    width: 100%;
    height: 3px;
    background: linear-gradient(90deg,#00f5ff,#ff00ff,#00ff9f);
    background-size: 300%;
    animation: neonMove 6s linear infinite;
    margin-bottom: 30px;
}

@keyframes neonMove {
    0% { background-position: 0%; }
    100% { background-position: 300%; }
}

/* Animated Brand Name */
.footer-brand {
    font-weight: 700;
    font-size: 24px;
    background: linear-gradient(90deg,#00f5ff,#ff00ff,#00ff9f);
    background-size: 300%;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: footerGlow 6s linear infinite;
    margin-bottom: 10px;
}

@keyframes footerGlow {
    0% { background-position: 0%; }
    100% { background-position: 300%; }
}

.footer-tagline {
    color: #ccc;
    letter-spacing: 1px;
}

/* Social Icons */
.social-icons a {
    color: #aaa;
    font-size: 26px;
    margin: 0 15px;
    transition: 0.4s;
}

.social-icons a:hover {
    color: #00ff9f;
    text-shadow: 0 0 15px #00ff9f;
    transform: scale(1.2);
}

/* Responsive Adjustments */
@media (max-width: 768px) {
    .footer-brand {
        font-size: 20px;
    }

    .social-icons a {
        font-size: 22px;
        margin: 0 10px;
    }
}

</style>
</head>

<body>

<div class="circle"></div>
<div class="circle"></div>

<nav class="navbar navbar-expand-lg fixed-top custom-navbar px-4">
    <a class="navbar-brand" href="#">CSMS</a>
    <div class="ms-auto">
        <a class="nav-link d-inline p-3" href="login.jsp">Login</a>
        <a class="nav-link d-inline" href="register.jsp">Register</a>
    </div>
</nav>

<!-- HERO -->
<section class="hero section">
<div class="container">
<h1>Future Computer Service</h1>
<p>Next Generation Repair & Billing Platform</p>
<a href="register.jsp" class="btn btn-custom btn-lg mt-3">Enter System</a>
</div>
</section>

<!-- STATS -->
<section class="section text-center stats">
<div class="container">
<div class="row g-4">
<div class="col-md-3"><h3>1200+</h3><p>Happy Clients</p></div>
<div class="col-md-3"><h3>3500+</h3><p>Repairs Done</p></div>
<div class="col-md-3"><h3>24/7</h3><p>Support</p></div>
<div class="col-md-3"><h3>99%</h3><p>Success Rate</p></div>
</div>
</div>
</section>

<!-- SERVICES -->
<section class="section">
<div class="container">
<h2 class="text-center">Our Services</h2>
<div class="section-divider"></div>
<div class="row g-4">
<div class="col-md-4">
<div class="glass-card">
<img src="https://images.unsplash.com/photo-1587202372775-e229f172b9d7" class="service-img">
<h5>Hardware Repair</h5>
<p>Advanced diagnostics & chip-level repair.</p>
</div>
</div>

<div class="col-md-4">
<div class="glass-card">
<img src="https://images.unsplash.com/photo-1518770660439-4636190af475" class="service-img">
<h5>Software Support</h5>
<p>OS installation & performance optimization.</p>
</div>
</div>

<div class="col-md-4">
<div class="glass-card">
<img src="https://images.unsplash.com/photo-1517433456452-f9633a875f6f" class="service-img">
<h5>Annual Maintenance</h5>
<p>Complete AMC service plans.</p>
</div>
</div>
</div>
</div>
</section>

<!-- MIRACLE -->
<section class="section">
<div class="container">
<h2 class="text-center">Our Miracle Repairs</h2>
<div class="section-divider"></div>
<div class="row g-4">
<div class="col-md-6">
<div class="glass-card">
<img src="https://www.stellarinfo.co.in/blog/wp-content/uploads/2025/10/Damaged-Hard-Disk-Platter-When-Data-Recovery-Is-Possible.jpg" class="service-img">
<p>Recovered data from severely damaged drives.</p>
</div>
</div>
<div class="col-md-6">
<div class="glass-card">
<img src="https://images.unsplash.com/photo-1587202372634-32705e3bf49c" class="service-img">
<p>Repaired water-damaged motherboards.</p>
</div>
</div>
</div>
</div>
</section>

<!-- RATING -->
<section class="section text-center">
<div class="container">
<h2>Trusted by Professionals</h2>
<div class="section-divider"></div>
<div class="rating-stars mb-3">
<i class="bi bi-star-fill"></i>
<i class="bi bi-star-fill"></i>
<i class="bi bi-star-fill"></i>
<i class="bi bi-star-fill"></i>
<i class="bi bi-star-half"></i>
</div>
<p class="lead">Rated 4.9/5 by 1200+ customers.</p>
</div>
</section>

<!-- CONTACT -->
<section class="section text-center">
<div class="container">
<h2>Contact Us</h2>
<div class="section-divider"></div>
<p>Email: support@csms.com</p>
<p>Phone: +91 9876543210</p>
<p>Bangalore, India</p>
</div>
</section>

<footer class="cyber-footer">
    <div class="neon-line"></div>

    <div class="container text-center">

        <h5 class="footer-brand">Asish &amp; Pinki</h5>

        <p class="mb-1">&copy; 2026 CSMS | Cyberpunk Portfolio Edition</p>

        <small class="footer-tagline">
            Secure &bull; Reliable &bull; Transparent
        </small>
        
        <div class="social-icons mt-4">
            <a href="https://www.linkedin.com/in/asish-khuntia-dataengg/" target="_blank">
                <i class="bi bi-linkedin"></i>
            </a>
            <a href="https://github.com/Asish-74" target="_blank">
                <i class="bi bi-github"></i>
            </a>
        </div>

    </div>
</footer>	

</body>
</html>